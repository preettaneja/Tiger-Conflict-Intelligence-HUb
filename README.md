<div align="center">

# 🐅 Tiger Conflict Intelligence Hub

### Turning human–wildlife conflict records into a map-driven early-warning dashboard

[![Node.js](https://img.shields.io/badge/Node.js-18%2B-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express-4.x-000000?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com/)
[![Leaflet](https://img.shields.io/badge/Leaflet-Maps-199900?style=for-the-badge&logo=leaflet&logoColor=white)](https://leafletjs.com/)
[![SQL](https://img.shields.io/badge/Data-SQL%20Dump-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](#-data-model)
[![Domain](https://img.shields.io/badge/Domain-Wildlife%20Conservation-F97316?style=for-the-badge)](#-overview)

</div>

---

## 📖 Overview

Human–wildlife conflict data usually sits in scattered incident logs: one table for sightings, another for settlements, another for rescue responses. Individually, none of them tell you **where the next incident is likely to happen**.

The **Tiger Conflict Intelligence Hub** integrates those records into a single analytical view. It joins incidents with the settlements, animals, environmental factors and rescue outcomes around them, scores each location for risk, and renders the result as an interactive **hotspot map** with a prioritised watchlist for field teams.

---

## ✨ Features

| | Feature | Description |
| :--: | :-- | :-- |
| 🗺️ | **Conflict hotspot map** | Interactive Leaflet map plotting incident locations and risk intensity |
| 🔥 | **Hotspot scoring** | Each location receives a composite score from incident history and severity |
| 📊 | **Risk distribution** | Breakdown of incidents across risk levels |
| 🧾 | **Incident intelligence table** | Searchable operational record of every logged conflict |
| 🚨 | **Priority watchlist** | Highest-risk zones surfaced first for preventive action |
| 📈 | **Trend snapshot** | Conflict types and response outcomes visualised side by side |
| 🔗 | **Multi-table integration** | Incidents enriched with settlement, animal, environment and rescue context |
| ♻️ | **Hot reload** | Dataset can be re-parsed at runtime without restarting the server |

---

## 🏗️ Architecture

```text
  dump-export.sql                server.js                     public/
  ┌──────────────┐        ┌────────────────────┐        ┌────────────────────┐
  │  SQL INSERT  │  ───►  │  Custom parser     │  ───►  │  Leaflet map       │
  │  statements  │        │  Table joins       │        │  Charts & metrics  │
  │  (6 tables)  │        │  Risk scoring      │        │  Incident table    │
  └──────────────┘        │  JSON REST API     │        │  Watchlist         │
                          └────────────────────┘        └────────────────────┘
```

The server reads the SQL dump directly and parses the `INSERT` tuples in memory, so the dashboard runs with **zero database setup** — ideal for demos, reviews and submissions, while keeping a clear upgrade path to a live MySQL connection.

---

## 🗄️ Data Model

| Table | Role in the analysis |
| :-- | :-- |
| `wildlife_incident` | Core record of each conflict event |
| `human_settlement` | Villages and settlements near the incident location |
| `animal` | Species involved, including tiger identification |
| `animal_incident` | Link table connecting animals to incidents |
| `environmental_factors` | Conditions surrounding each event |
| `rescueaction` | Response actions taken and their outcomes |

These tables are joined server-side into a single **enriched incident** object that powers every widget on the dashboard.

---

## 🔌 API Reference

| Method | Endpoint | Description |
| :-- | :-- | :-- |
| `GET` | `/api/dashboard` | Aggregated summary, risk distribution, hotspots and watchlist |
| `GET` | `/api/incidents` | Full list of enriched incident records |
| `GET` | `/api/health` | Service health check |
| `POST` | `/api/reload` | Re-parses the SQL dump and refreshes the in-memory dataset |

---

## 🛠️ Tech Stack

| Layer | Technology |
| :-- | :-- |
| **Backend** | Node.js, Express |
| **Data source** | SQL dump parsed at runtime (MySQL-compatible schema) |
| **Frontend** | HTML, CSS, vanilla JavaScript |
| **Mapping** | Leaflet.js |
| **Analytics** | Custom risk scoring and aggregation logic |

---

## 🚀 Getting Started

### Prerequisites

- Node.js 18 or newer

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/preettaneja/Tiger-Conflict-Intelligence-HUb.git
cd Tiger-Conflict-Intelligence-HUb

# 2. Install dependencies
npm install

# 3. Start the server
npm start
```

Then open **`http://localhost:3000`** in your browser.

---

## 📁 Project Structure

```text
Tiger-Conflict-Intelligence-HUb/
├── public/
│   ├── index.html          # Dashboard shell and layout
│   ├── styles.css          # Visual design system
│   └── app.js              # Map, charts and table rendering
├── dump-export.sql         # Source dataset (six related tables)
├── server.js               # Express API, SQL parser and risk engine
├── package.json
└── README.md
```

---

## 🌍 Why It Matters

- **Prevention over reaction** — mapping risk before an incident lets forest departments intervene early.
- **Fewer casualties on both sides** — better warnings protect villagers and reduce retaliatory killings of tigers.
- **Evidence-based patrol planning** — the watchlist converts historical data into concrete field priorities.

---

## 🗺️ Roadmap

- [ ] Swap the SQL dump for a live MySQL connection with pooled queries
- [ ] Add authentication and role-based access for forest department users
- [ ] Introduce a predictive model for forward-looking risk forecasting
- [ ] Add time-slider playback to visualise how hotspots shift seasonally
- [ ] Add dashboard screenshots and a hosted demo link

---

<div align="center">

**Built by [Preet Taneja](https://github.com/preettaneja)** · AI & Data Science, NIIT University

Shared for academic and educational reference.

</div>
