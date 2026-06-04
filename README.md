# Tiger Conflict Intelligence Hub

A professional Node.js dashboard for visualizing human-wildlife conflict risk zones using SQL-dump data.

## Features
- Professional animated frontend
- Interactive hotspot map
- Risk metrics and watchlist
- Incident intelligence table
- Reads `dump-export.sql` directly for demo/submission use
- No live MySQL setup required for the current version

## Tech Stack
- Node.js
- Express
- HTML/CSS/JavaScript
- Leaflet.js for map visualization

## Project Structure
```text
.
├── public/
│   ├── app.js
│   ├── index.html
│   └── styles.css
├── dump-export.sql
├── package.json
├── package-lock.json
├── server.js
└── README.md
```

## Run Locally
```bash
npm install
npm start
```

Open `http://localhost:3000`

## Notes
This version uses the provided SQL dump as the source of truth so it is easy to demo and submit.
It can be upgraded later to use a live MySQL database, authentication, admin tools, or predictive APIs.
