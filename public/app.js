let dashboardData = null;
let map;
let markersLayer;

const els = {
  metricsGrid: document.getElementById('metricsGrid'),
  incidentTable: document.getElementById('incidentTable'),
  incidentCount: document.getElementById('incidentCount'),
  watchlist: document.getElementById('watchlist'),
  riskFilter: document.getElementById('riskFilter'),
  searchInput: document.getElementById('searchInput'),
  reloadBtn: document.getElementById('reloadBtn'),
  focusBtn: document.getElementById('focusBtn'),
  systemStatus: document.getElementById('systemStatus'),
  riskBars: document.getElementById('riskBars'),
  typeBars: document.getElementById('typeBars'),
  outcomeBars: document.getElementById('outcomeBars')
};

function initParticles() {
  const canvas = document.getElementById('particleCanvas');
  if (!canvas) return;
  const ctx = canvas.getContext('2d');
  let particles = [];
  let mouse = { x: null, y: null, radius: 120 };
  let animationFrame;

  const setSize = () => {
    canvas.width = window.innerWidth * Math.min(window.devicePixelRatio || 1, 2);
    canvas.height = window.innerHeight * Math.min(window.devicePixelRatio || 1, 2);
    canvas.style.width = `${window.innerWidth}px`;
    canvas.style.height = `${window.innerHeight}px`;
    ctx.setTransform(1, 0, 0, 1, 0, 0);
    ctx.scale(Math.min(window.devicePixelRatio || 1, 2), Math.min(window.devicePixelRatio || 1, 2));
    const count = Math.max(36, Math.min(90, Math.floor(window.innerWidth / 18)));
    particles = Array.from({ length: count }, () => ({
      x: Math.random() * window.innerWidth,
      y: Math.random() * window.innerHeight,
      vx: (Math.random() - 0.5) * 0.35,
      vy: (Math.random() - 0.5) * 0.35,
      size: Math.random() * 2.1 + 0.7
    }));
  };

  const draw = () => {
    ctx.clearRect(0, 0, window.innerWidth, window.innerHeight);

    for (let i = 0; i < particles.length; i += 1) {
      const p = particles[i];
      p.x += p.vx;
      p.y += p.vy;

      if (p.x < 0 || p.x > window.innerWidth) p.vx *= -1;
      if (p.y < 0 || p.y > window.innerHeight) p.vy *= -1;

      if (mouse.x !== null) {
        const dx = mouse.x - p.x;
        const dy = mouse.y - p.y;
        const dist = Math.sqrt(dx * dx + dy * dy);
        if (dist < mouse.radius) {
          p.x -= dx * 0.0035;
          p.y -= dy * 0.0035;
        }
      }

      ctx.beginPath();
      ctx.fillStyle = 'rgba(113, 242, 200, 0.42)';
      ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
      ctx.fill();

      for (let j = i + 1; j < particles.length; j += 1) {
        const q = particles[j];
        const dx = p.x - q.x;
        const dy = p.y - q.y;
        const dist = Math.sqrt(dx * dx + dy * dy);
        if (dist < 110) {
          ctx.beginPath();
          ctx.strokeStyle = `rgba(100, 164, 255, ${0.12 * (1 - dist / 110)})`;
          ctx.lineWidth = 1;
          ctx.moveTo(p.x, p.y);
          ctx.lineTo(q.x, q.y);
          ctx.stroke();
        }
      }
    }

    animationFrame = window.requestAnimationFrame(draw);
  };

  window.addEventListener('mousemove', (e) => {
    mouse.x = e.clientX;
    mouse.y = e.clientY;
  });
  window.addEventListener('mouseleave', () => {
    mouse.x = null;
    mouse.y = null;
  });
  window.addEventListener('resize', setSize);

  setSize();
  draw();

  return () => window.cancelAnimationFrame(animationFrame);
}

function initRevealAnimations() {
  const observer = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.classList.add('visible');
        observer.unobserve(entry.target);
      }
    });
  }, { threshold: 0.12 });

  document.querySelectorAll('.reveal').forEach((el) => observer.observe(el));
}

function activateDynamicReveals(scope = document) {
  scope.querySelectorAll('.metric-card, .watch-card, .bar-row').forEach((el, index) => {
    if (!el.classList.contains('reveal')) {
      el.classList.add('reveal', 'reveal-up');
      el.style.transitionDelay = `${Math.min(index * 45, 280)}ms`;
      requestAnimationFrame(() => el.classList.add('visible'));
    }
  });
}

async function fetchDashboard() {
  const res = await fetch('/api/dashboard');
  dashboardData = await res.json();
  render();
}

function filteredIncidents() {
  if (!dashboardData) return [];
  const risk = els.riskFilter.value;
  const q = els.searchInput.value.trim().toLowerCase();
  return dashboardData.incidents.filter((item) => {
    const riskMatch = risk === 'all' || item.risk_level === risk;
    const text = [
      item.settlement?.name,
      item.conflict_type,
      item.priority_band,
      ...(item.species_list || [])
    ].join(' ').toLowerCase();
    const searchMatch = !q || text.includes(q);
    return riskMatch && searchMatch;
  });
}

function renderMetrics(summary) {
  const cards = [
    ['Total incidents', summary.totalIncidents, 'Historical conflict records loaded'],
    ['High-risk zones', summary.highRiskIncidents, 'Immediate intervention candidates'],
    ['Tiger-linked incidents', summary.tigerLinkedIncidents, 'Species-specific concern cluster'],
    ['Avg response time', `${summary.avgResponseTime} min`, 'Forest and local team response'],
    ['Human casualties', summary.totalCasualties, 'Recorded people affected'],
    ['Property damage', `₹${summary.totalDamage.toLocaleString()}`, 'Estimated economic impact'],
    ['Settlements covered', summary.settlementsCovered, 'Villages, towns, and resorts'],
    ['Critical hotspots', summary.criticalHotspots, 'Highest composite hotspot score']
  ];
  els.metricsGrid.innerHTML = cards.map(([label, value, note]) => `
    <article class="metric-card glass">
      <p>${label}</p>
      <h3>${value}</h3>
      <span>${note}</span>
    </article>
  `).join('');
}

function renderBars(container, items) {
  const max = Math.max(...items.map((x) => x.value), 1);
  container.innerHTML = `<div class="bar-list">${items.map((item) => `
    <div class="bar-row">
      <div class="bar-head"><span>${item.label}</span><strong>${item.value}</strong></div>
      <div class="bar-track"><div class="bar-fill" style="width:${(item.value / max) * 100}%"></div></div>
    </div>
  `).join('')}</div>`;
}

function ensureMap(incidents) {
  if (!map) {
    map = L.map('map', { zoomControl: false }).setView([27.9, 76.9], 8);
    L.control.zoom({ position: 'bottomright' }).addTo(map);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      maxZoom: 19,
      attribution: '&copy; OpenStreetMap contributors'
    }).addTo(map);
    markersLayer = L.layerGroup().addTo(map);
  }
  markersLayer.clearLayers();

  incidents.forEach((incident) => {
    const color = incident.risk_level === 'High' ? '#ff6d7a' : incident.risk_level === 'Medium' ? '#ffbc5a' : '#68d391';
    const marker = L.circleMarker([incident.latitude, incident.longitude], {
      radius: 8 + Math.min(incident.hotspot_score / 15, 10),
      color,
      fillColor: color,
      fillOpacity: 0.8,
      weight: 2
    });
    marker.bindPopup(`
      <strong>${incident.settlement?.name || 'Unknown settlement'}</strong><br>
      Risk: ${incident.risk_level}<br>
      Conflict: ${incident.conflict_type}<br>
      Species: ${(incident.species_list || []).join(', ') || 'N/A'}<br>
      Hotspot score: ${incident.hotspot_score}<br>
      Casualties: ${incident.human_casualties}
    `);
    marker.addTo(markersLayer);
  });

  if (incidents.length) {
    const bounds = L.latLngBounds(incidents.map((i) => [i.latitude, i.longitude]));
    map.fitBounds(bounds.pad(0.15));
  }
}

function renderTable(incidents) {
  els.incidentCount.textContent = `${incidents.length} records`;
  els.incidentTable.innerHTML = incidents.map((item) => `
    <tr>
      <td>#${item.incident_id}</td>
      <td>${item.incident_date}</td>
      <td>${item.settlement?.name || 'Unknown'}</td>
      <td><span class="tag ${item.risk_level}">${item.risk_level}</span></td>
      <td>${item.conflict_type}</td>
      <td>${(item.species_list || []).join(', ') || 'N/A'}</td>
      <td><span class="tag ${item.priority_band}">${item.hotspot_score} · ${item.priority_band}</span></td>
    </tr>
  `).join('');
}

function renderWatchlist(incidents) {
  const top = [...incidents].sort((a, b) => b.hotspot_score - a.hotspot_score).slice(0, 5);
  els.watchlist.innerHTML = top.map((item) => `
    <article class="watch-card">
      <h4>${item.settlement?.name || 'Unknown area'} <span class="tag ${item.priority_band}">${item.priority_band}</span></h4>
      <div class="watch-meta">
        <div><strong>Conflict:</strong> ${item.conflict_type}</div>
        <div><strong>Species involved:</strong> ${(item.species_list || []).join(', ') || 'N/A'}</div>
        <div><strong>Weather-linked water distance:</strong> ${item.factor?.water_source_distance ?? 'N/A'} km</div>
        <div><strong>Response outcome:</strong> ${item.rescue?.outcome || 'N/A'} in ${item.rescue?.response_time || '-'} min</div>
      </div>
    </article>
  `).join('');
}

function render() {
  renderMetrics(dashboardData.summary);
  renderBars(els.riskBars, dashboardData.charts.riskDistribution);
  renderBars(els.typeBars, dashboardData.charts.conflictTypes);
  renderBars(els.outcomeBars, dashboardData.charts.responseOutcomes);
  const incidents = filteredIncidents();
  renderTable(incidents);
  renderWatchlist(incidents);
  ensureMap(incidents);
  activateDynamicReveals();
}

els.riskFilter.addEventListener('change', render);
els.searchInput.addEventListener('input', render);
els.focusBtn.addEventListener('click', () => {
  const top = filteredIncidents().sort((a, b) => b.hotspot_score - a.hotspot_score).slice(0, 5);
  ensureMap(top.length ? top : filteredIncidents());
});
els.reloadBtn.addEventListener('click', async () => {
  els.systemStatus.textContent = 'Reloading SQL data…';
  await fetch('/api/reload', { method: 'POST' });
  await fetchDashboard();
  els.systemStatus.textContent = 'SQL data reloaded successfully';
});

initParticles();
initRevealAnimations();
fetchDashboard().catch((err) => {
  console.error(err);
  els.systemStatus.textContent = 'Unable to load dashboard data';
});
