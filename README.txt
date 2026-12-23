Cache browser app

Local use:
1. Extract this folder.
2. Double-click Start-Cache.cmd. Python must be installed.
3. Keep the local server window open and open Cache in Chrome or Edge.
4. Use the browser menu to install Cache.

Hosting:
Upload the entire folder to a static HTTPS host. Open its URL in Chrome or Edge,
then use the browser menu to install Cache. Do not open index.html as a file if
you want installation or offline support; service workers require HTTPS or localhost.
GitHub Pages does not support the COOP/COEP response headers required by some
games. To deploy on Netlify, import this GitHub repository; netlify.toml builds
and publishes only the app files from public/. COEP credentialless can omit cookies
from cross-origin requests that do not use CORS. Before changing hosts, export a
backup; browser data does not transfer between site origins.

Games:
Use Settings > Backup > Export backup in the existing browser version to create
cache-backup.json. In this app, open Settings > Backup > Import backup and select
that JSON file.
Added EXE files download in a browser; browsers cannot launch Windows programs.
Some game sites block iframe embedding. The Wasm Arcade GTA 5 page opens in a new
tab; allow popups for Cache if prompted.
