const express = require('express');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

const SQL_FILE = path.join(__dirname, 'dump-export.sql');

function splitSqlTuples(valuesPart) {
  const tuples = [];
  let current = '';
  let depth = 0;
  let inQuote = false;
  for (let i = 0; i < valuesPart.length; i++) {
    const ch = valuesPart[i];
    const prev = valuesPart[i - 1];
    if (ch === "'" && prev !== '\\') inQuote = !inQuote;
    if (!inQuote && ch === '(') {
      if (depth === 0) current = '';
      depth++;
      continue;
    }
    if (!inQuote && ch === ')') {
      depth--;
      if (depth === 0) {
        tuples.push(current);
        current = '';
        continue;
      }
    }
    if (depth > 0) current += ch;
  }
  return tuples;
}

function parseTuple(tupleStr) {
  const values = [];
  let current = '';
  let inQuote = false;
  for (let i = 0; i < tupleStr.length; i++) {
    const ch = tupleStr[i];
    const prev = tupleStr[i - 1];
    if (ch === "'" && prev !== '\\') {
      inQuote = !inQuote;
      continue;
    }
    if (ch === ',' && !inQuote) {
      values.push(current.trim());
      current = '';
      continue;
    }
    current += ch;
  }
  if (current.length) values.push(current.trim());
  return values.map((v) => {
    if (v === 'NULL') return null;
    if (/^-?\d+\.\d+$/.test(v)) return Number(v);
    if (/^-?\d+$/.test(v)) return Number(v);
    return v.replace(/\\'/g, "'");
  });
}

function parseInsertTable(sql, tableName) {
  const regex = new RegExp(`INSERT INTO \\\`${tableName}\\\` VALUES ([\\s\\S]*?);`, 'g');
  const rows = [];
  let match;
  while ((match = regex.exec(sql)) !== null) {
    const tuples = splitSqlTuples(match[1]);
    tuples.forEach((tuple) => rows.push(parseTuple(tuple)));
  }
  return rows;
}

function loadData() {
  const sql = fs.readFileSync(SQL_FILE, 'utf8');

  const incidents = parseInsertTable(sql, 'wildlife_incident').map((r) => ({
    incident_id: r[0],
    incident_date: r[1],
    time: r[2],
    latitude: r[3],
    longitude: r[4],
    human_casualties: r[5],
    property_damage: r[6],
    severity_level: r[7],
    risk_level: r[8],
    conflict_type: r[9],
    settlement_id: r[10],
    factor_id: r[11]
  }));

  const settlements = parseInsertTable(sql, 'human_settlement').map((r) => ({
    settlement_id: r[0],
    name: r[1],
    type: r[2],
    latitude: r[3],
    longitude: r[4],
    population: r[5]
  }));

  const animals = parseInsertTable(sql, 'animal').map((r) => ({
    animal_id: r[0],
    species: r[1],
    age: r[2],
    gender: r[3],
    health_status: r[4],
    tag_id: r[5],
    previous_location: r[6]
  }));

  const animalIncident = parseInsertTable(sql, 'animal_incident').map((r) => ({
    animal_id: r[0],
    incident_id: r[1]
  }));

  const factors = parseInsertTable(sql, 'environmental_factors').map((r) => ({
    factor_id: r[0],
    temp: r[1],
    rainfall: r[2],
    vegetation_index: r[3],
    water_source_distance: r[4],
    latitude: r[5],
    longitude: r[6],
    incident_date: r[7]
  }));

  const rescueActions = parseInsertTable(sql, 'rescueaction').map((r) => ({
    action_id: r[0],
    incident_id: r[1],
    team_type: r[2],
    response_time: r[3],
    outcome: r[4]
  }));

  const settlementMap = new Map(settlements.map((s) => [s.settlement_id, s]));
  const factorMap = new Map(factors.map((f) => [f.factor_id, f]));
  const rescueMap = new Map(rescueActions.map((r) => [r.incident_id, r]));
  const animalsByIncident = animalIncident.reduce((acc, row) => {
    if (!acc[row.incident_id]) acc[row.incident_id] = [];
    const animal = animals.find((a) => a.animal_id === row.animal_id);
    if (animal) acc[row.incident_id].push(animal);
    return acc;
  }, {});

  const enrichedIncidents = incidents.map((incident) => {
    const settlement = settlementMap.get(incident.settlement_id) || null;
    const factor = factorMap.get(incident.factor_id) || null;
    const rescue = rescueMap.get(incident.incident_id) || null;
    const linkedAnimals = animalsByIncident[incident.incident_id] || [];
    const tigerCount = linkedAnimals.filter((a) => a.species === 'Tiger').length;
    const hotspotScore = Math.round(
      (incident.risk_level === 'High' ? 40 : incident.risk_level === 'Medium' ? 25 : 10) +
      incident.human_casualties * 10 +
      Math.min((incident.property_damage || 0) / 300, 25) +
      (factor ? Math.max(0, 8 - factor.water_source_distance) * 2 : 0) +
      tigerCount * 8
    );

    return {
      ...incident,
      settlement,
      factor,
      rescue,
      animals: linkedAnimals,
      species_list: [...new Set(linkedAnimals.map((a) => a.species))],
      tiger_count: tigerCount,
      hotspot_score: hotspotScore,
      priority_band: hotspotScore >= 70 ? 'Critical' : hotspotScore >= 45 ? 'Elevated' : 'Watch'
    };
  });

  const summary = {
    totalIncidents: enrichedIncidents.length,
    highRiskIncidents: enrichedIncidents.filter((i) => i.risk_level === 'High').length,
    totalCasualties: enrichedIncidents.reduce((sum, i) => sum + (i.human_casualties || 0), 0),
    totalDamage: enrichedIncidents.reduce((sum, i) => sum + (i.property_damage || 0), 0),
    tigerLinkedIncidents: enrichedIncidents.filter((i) => i.tiger_count > 0).length,
    settlementsCovered: settlements.length,
    avgResponseTime: Math.round(
      rescueActions.reduce((sum, r) => sum + (r.response_time || 0), 0) / rescueActions.length
    ),
    criticalHotspots: enrichedIncidents.filter((i) => i.priority_band === 'Critical').length
  };

  const charts = {
    riskDistribution: ['Low', 'Medium', 'High'].map((level) => ({
      label: level,
      value: enrichedIncidents.filter((i) => i.risk_level === level).length
    })),
    conflictTypes: [...new Set(enrichedIncidents.map((i) => i.conflict_type))].map((type) => ({
      label: type,
      value: enrichedIncidents.filter((i) => i.conflict_type === type).length
    })),
    incidentsBySettlement: settlements.map((s) => ({
      label: s.name,
      value: enrichedIncidents.filter((i) => i.settlement_id === s.settlement_id).length
    })).filter((x) => x.value > 0),
    responseOutcomes: [...new Set(rescueActions.map((r) => r.outcome))].map((outcome) => ({
      label: outcome,
      value: rescueActions.filter((r) => r.outcome === outcome).length
    }))
  };

  return { incidents: enrichedIncidents, settlements, animals, factors, rescueActions, summary, charts };
}

let cache = loadData();

app.get('/api/dashboard', (req, res) => {
  res.json(cache);
});

app.get('/api/incidents', (req, res) => {
  const { risk, search } = req.query;
  let items = [...cache.incidents];
  if (risk) items = items.filter((i) => i.risk_level.toLowerCase() === risk.toLowerCase());
  if (search) {
    const q = search.toLowerCase();
    items = items.filter((i) =>
      i.conflict_type.toLowerCase().includes(q) ||
      i.priority_band.toLowerCase().includes(q) ||
      (i.settlement?.name || '').toLowerCase().includes(q) ||
      i.species_list.join(', ').toLowerCase().includes(q)
    );
  }
  res.json(items);
});

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', records: cache.incidents.length });
});

app.post('/api/reload', (req, res) => {
  cache = loadData();
  res.json({ status: 'reloaded', records: cache.incidents.length });
});

app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.listen(PORT, () => {
  console.log(`Tiger conflict dashboard running on http://localhost:${PORT}`);
});
