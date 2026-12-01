// Replay the archived, unmodified actual PTY streams with two terminal themes.
// The white rendering is an internal content-preservation check. Only dark
// screenshots are inserted into the revised documents.
const fs = require('node:fs');
const path = require('node:path');
const http = require('node:http');
const {createRequire} = require('node:module');
const runtime = 'C:/Users/hwx/.cache/codex-runtimes/codex-primary-runtime/dependencies';
const req = createRequire(path.join(runtime, 'node/node_modules/.capture.cjs'));
const {chromium} = req('playwright');
const work = __dirname;
const reports = JSON.parse(fs.readFileSync(path.join(work, 'inventory.json'), 'utf8'));
const staticRoot = path.join(runtime, 'node/node_modules/playwright-core/lib/vite/traceViewer');
const htmlByLab = new Map();
for (const report of reports) {
  const source = fs.readFileSync(report.capture_script, 'utf8');
  const literal = source.match(/const HTML = (`[\s\S]*?`);/)[1];
  let html = new Function('return ' + literal)();
  html = html.replace(/window\.socket = new WebSocket[\s\S]*?window\.ready = true;/,
    "window.ready = true;");
  if (html.includes('new WebSocket')) throw new Error('Live capture code was not removed');
  htmlByLab.set(String(report.lab), html);
}
const server = http.createServer((request, response) => {
  const url = new URL(request.url, 'http://127.0.0.1');
  if (url.pathname === '/') {
    response.writeHead(200, {'content-type': 'text/html; charset=utf-8'});
    response.end(htmlByLab.get(url.searchParams.get('lab')));
    return;
  }
  const rel = decodeURIComponent(url.pathname.replace(/^\/static\//, ''));
  const file = path.resolve(staticRoot, rel);
  if (!url.pathname.startsWith('/static/') || !file.startsWith(staticRoot + path.sep) || !fs.existsSync(file)) {
    response.writeHead(404); response.end(); return;
  }
  response.writeHead(200, {'content-type': file.endsWith('.js') ? 'application/javascript' : 'text/css'});
  fs.createReadStream(file).pipe(response);
});

async function main() {
  await new Promise(resolve => server.listen(0, '127.0.0.1', resolve));
  const browser = await chromium.launch({
    executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe',
    headless: true,
  });
  const results = [];
  try {
    const page = await browser.newPage({viewport: {width: 1400, height: 1800}, deviceScaleFactor: 2});
    page.on('pageerror', error => { throw error; });
    for (const report of reports) {
      await page.goto(`http://127.0.0.1:${server.address().port}/?lab=${report.lab}`);
      await page.waitForFunction(() => window.ready);
      await page.evaluate(() => document.fonts.ready);
      for (const figure of report.figures) {
        const transcript = fs.readFileSync(figure.ansi, 'utf8');
        const state = await page.evaluate(async ({figure, transcript}) => {
          term.reset();
          term.options.theme = {background:'#ffffff', foreground:'#111827', cursor:'#334155', selectionBackground:'#c8dbf5'};
          const old = document.getElementById('dark-theme'); if (old) old.remove();
          const el = document.getElementById('terminal');
          el.style.width = figure.width + 'px';
          el.style.height = figure.height + 'px';
          await new Promise(resolve => term.write(figure.initial_prompt + transcript, resolve));
          await document.fonts.ready;
          await new Promise(resolve => requestAnimationFrame(() => requestAnimationFrame(resolve)));
          const buffer = term.buffer.active;
          return {cols: term.cols, rows: term.rows, cursorY: buffer.cursorY,
            text: Array.from({length: buffer.length}, (_, i) => buffer.getLine(i).translateToString(true))};
        }, {figure, transcript});
        await page.locator('#capture').screenshot({path: figure.white_png});
        const darkState = await page.evaluate(async () => {
          term.options.theme = {background:'#0c0c0c', foreground:'#f2f2f2', cursor:'#f2f2f2', selectionBackground:'#264f78'};
          const style = document.createElement('style'); style.id = 'dark-theme';
          style.textContent = `html,body{background:#0c0c0c;color:#f2f2f2}
            #capture{background:#0c0c0c;border-color:#444}
            #bar{background:#202020;color:#f2f2f2;border-bottom-color:#444}
            #bar i{background:#333;color:#fff}`;
          document.head.appendChild(style);
          await new Promise(resolve => requestAnimationFrame(() => requestAnimationFrame(resolve)));
          const b = term.buffer.active;
          return {cols: term.cols, rows: term.rows, cursorY: b.cursorY,
            text: Array.from({length: b.length}, (_, i) => b.getLine(i).translateToString(true))};
        });
        if (JSON.stringify(state) !== JSON.stringify(darkState)) throw new Error('Theme changed terminal text');
        await page.locator('#capture').screenshot({path: figure.dark_png});
        results.push({lab: report.lab, name: figure.name, original: figure.source_png,
          white: figure.white_png, dark: figure.dark_png, cols: state.cols,
          cursorY: state.cursorY, text: state.text, theme_only: true});
        console.log(`lab${report.lab} ${figure.name}`);
      }
    }
    fs.writeFileSync(path.join(work, 'capture_audit.json'), JSON.stringify(results, null, 2));
  } finally {
    await browser.close(); server.close();
  }
}
main().catch(error => {console.error(error); server.close(); process.exitCode = 1;});
