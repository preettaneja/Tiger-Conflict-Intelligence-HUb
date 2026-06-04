Tiger Conflict Intelligence Hub - Node.js Version

How to run:
1. Open terminal inside this folder
2. Run: npm install
3. Run: npm start
4. Open: http://localhost:3000

What this app does:
- Reads your dump-export.sql file directly
- Parses incidents, settlements, animals, rescue actions, and environmental factors
- Displays them in a professional frontend dashboard
- Shows risk metrics, hotspot scores, a live filterable incident table, and an interactive map

Project structure:
- server.js -> Express backend and SQL parser
- public/index.html -> frontend layout
- public/styles.css -> professional UI styling
- public/app.js -> dashboard rendering logic
- dump-export.sql -> your provided database dump

Important note:
This version does not require MySQL to demo the project. It uses your SQL dump as the source of truth.
If later you want, this can be upgraded to:
- MySQL live connection
- login/admin panel
- alert engine
- predictive model API
- satellite layer integration

GitHub tip: do not upload node_modules. This package is already cleaned and ready for GitHub.
