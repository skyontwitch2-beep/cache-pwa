const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '..');
const site = path.join(root, 'public');
const assets = [
  'index.html',
  'manifest.webmanifest',
  'service-worker.js',
  'icons/icon-192.png',
  'icons/icon-512.png',
];

fs.rmSync(site, { recursive: true, force: true });

for (const asset of assets) {
  const source = path.join(root, asset);
  const destination = path.join(site, asset);
  fs.mkdirSync(path.dirname(destination), { recursive: true });
  fs.copyFileSync(source, destination);
}
