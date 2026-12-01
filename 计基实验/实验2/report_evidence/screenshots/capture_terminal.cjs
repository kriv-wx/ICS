// Capture actual WSL process output through a browser-based xterm terminal.
const fs = require('node:fs');
const path = require('node:path');
const http = require('node:http');
const {spawn} = require('node:child_process');
const {createRequire} = require('node:module');

const RUNTIME = 'C:/Users/hwx/.cache/codex-runtimes/codex-primary-runtime/dependencies';
const dependencyRequire = createRequire(path.join(RUNTIME, 'node/node_modules/.capture.cjs'));
const {chromium} = dependencyRequire('playwright');
const WebSocket = dependencyRequire('faye-websocket');
const ROOT = path.resolve(__dirname, '../..');
const STATIC = path.join(RUNTIME, 'node/node_modules/playwright-core/lib/vite/traceViewer');
const HTML = `<!doctype html><html><head><meta charset="utf-8">
<link rel="stylesheet" href="/static/xtermModule.kHJ-D0s7.css">
<style>
*{box-sizing:border-box}html,body{margin:0;background:#fff;color:#111}
#capture{width:max-content;border:1px solid #a5abb3;background:#fff}
#bar{height:38px;display:flex;align-items:center;padding:0 16px;background:#edf0f4;border-bottom:1px solid #a5abb3;font:14px 'Microsoft YaHei',sans-serif;gap:9px}
#bar i{font-style:normal;background:#222d3d;color:white;border-radius:3px;font:14px Consolas;padding:1px 5px}
#terminal{padding:12px 14px 10px 14px;overflow:hidden}.xterm-viewport{overflow:hidden!important}
</style></head><body><main id="capture"><header id="bar"><i>&gt;_</i> WSL Ubuntu　—　bash</header><div id="terminal"></div></main>
<script type="module">
import Xterm from '/static/assets/xtermModule-BuZfJS5v.js';
window.term = new Xterm.Terminal({cols:100,rows:54,fontSize:20,lineHeight:1.12,
  fontFamily:"Consolas, 'Microsoft YaHei', monospace",cursorBlink:false,
  theme:{background:'#ffffff',foreground:'#111827',cursor:'#334155',selectionBackground:'#c8dbf5'},scrollback:10000,
  allowProposedApi:true,convertEol:false});
term.open(document.getElementById('terminal'));
window.socket = new WebSocket('ws://' + location.host + '/pty');
window.transcript = '';
socket.addEventListener('message',event=>{transcript+=event.data;term.write(event.data)});
term.onData(data=>socket.send(data));
window.sendCommand=command=>socket.send(command+'\\r');
window.promptReady=()=>{let b=term.buffer.active;return (b.getLine(b.baseY+b.cursorY)?.translateToString(true)||'').endsWith('report_evidence$ ')};
window.ready = true;
</script></body></html>`;

const sessions = new Set();
const server = http.createServer((req,res)=>{
  if (req.url === '/') {res.writeHead(200,{'content-type':'text/html; charset=utf-8'});res.end(HTML);return;}
  const relative = decodeURIComponent(req.url.split('?')[0].replace(/^\/static\//,''));
  const file = path.resolve(STATIC,relative);
  if (!req.url.startsWith('/static/') || !file.startsWith(STATIC + path.sep) || !fs.existsSync(file)) {res.writeHead(404);res.end();return;}
  const type = file.endsWith('.js') ? 'application/javascript' : file.endsWith('.css') ? 'text/css' : 'application/octet-stream';
  res.writeHead(200,{'content-type':type});fs.createReadStream(file).pipe(res);
});
server.on('upgrade',(req,socket,head)=>{
  if (!WebSocket.isWebSocket(req)) return;
  const ws = new WebSocket(req,socket,head);
  const child=spawn('wsl.exe',['--cd',ROOT,'--','python3','report_evidence/screenshots/pty_bridge.py'],{windowsHide:true,stdio:['pipe','pipe','pipe']});
  sessions.add(child);
  let stderr='';child.stderr.on('data',b=>stderr+=b.toString('utf8'));
  child.stdout.on('data',b=>ws.send(b.toString('utf8')));
  ws.on('message',event=>child.stdin.write(event.data));
  ws.on('close',()=>child.stdin.end());
  child.on('exit',()=>{sessions.delete(child);ws.close();if(stderr)fs.writeFileSync(path.join(__dirname,'wsl_launcher_stderr.txt'),stderr)});
});

async function settle(page) {
  await page.waitForFunction(()=>window.promptReady?.(),{timeout:30000});
  await page.waitForTimeout(180);
}
async function command(page,cmd) {
  await page.evaluate(s=>window.sendCommand(s),cmd);
  await page.waitForTimeout(100);
  await settle(page);
}

(async()=>{
  await new Promise(resolve=>server.listen(0,'127.0.0.1',resolve));
  const port=server.address().port;
  const browser=await chromium.launch({executablePath:'C:/Program Files/Google/Chrome/Application/chrome.exe',headless:true});
  try {
    const page=await browser.newPage({viewport:{width:1400,height:1800},deviceScaleFactor:2});
    page.on('pageerror',e=>console.error('Browser error:',e.message));
    await page.goto('http://127.0.0.1:'+port);
    await page.waitForFunction(()=>window.ready);
    await page.waitForTimeout(700);
    await page.evaluate(()=>sendCommand('cd report_evidence'));
    await settle(page);

    const figures=[
      {name:'01_task1_before',commands:["./task1_release | sed -n '1,18p'"]},
      {name:'02_task1_after',commands:["./task1_release | sed -n '20,33p'"]},
      {name:'03_task1_timing',commands:["./task1_debug | tee task1_debug.txt | sed -n '35,38p'","./task1_release | tee task1_release.txt | sed -n '35,38p'"]},
      {name:'04_task2_timing',commands:["./task2_debug | tee task2_debug.txt | sed -n '4,5p;37,40p'","./task2_release | tee task2_release.txt | sed -n '4,5p;37,40p'"]},
      {name:'05_task3_optimizations',commands:["./task3_release | tee task3_release.txt | sed -n '1,2p;15,28p'"]},
      {name:'06_task4_algorithms',commands:["./task4_release | tee task4_release.txt | sed -n '1,3p;36,51p'"]},
      {name:'07_average_validation',commands:["./check_average | tee correctness_average.txt"]},
      {name:'08_sort_validation',commands:["./check_sort | tee correctness_sort.txt"]},
    ];
    const metadata=[];
    for (const figure of figures) {
      await page.evaluate(()=>document.getElementById('terminal').style.height='');
      await command(page,'clear');
      await page.evaluate(()=>{term.clear();window.transcript=''});
      for (const cmd of figure.commands) await command(page,cmd);
      await page.evaluate(async()=>{await document.fonts.ready;await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)))});
      const metrics=await page.evaluate(()=>{
        const dims=term._core._renderService.dimensions.css.cell;
        const used=term.buffer.active.cursorY+2;
        const width=Math.ceil(dims.width*term.cols)+28;
        const height=Math.ceil(dims.height*used)+24;
        document.getElementById('terminal').style.width=width+'px';
        document.getElementById('terminal').style.height=height+'px';
        return {width,height,usedRows:used,cols:term.cols};
      });
      await page.waitForTimeout(100);
      const file=path.join(__dirname,figure.name+'.png');
      await page.locator('#capture').screenshot({path:file});
      const transcript=await page.evaluate(()=>window.transcript);
      fs.writeFileSync(path.join(__dirname,figure.name+'.ansi.txt'),transcript);
      metadata.push({...figure,...metrics,file});
      console.log(figure.name,metrics);
    }
    fs.writeFileSync(path.join(__dirname,'capture_manifest.json'),JSON.stringify({method:'Actual interactive WSL bash PTY rendered by xterm; browser screenshot, no reconstructed output',figures:metadata},null,2));
    await page.evaluate(()=>sendCommand('exit'));
    await page.waitForTimeout(250);
  } finally {
    await browser.close();
    for (const child of sessions) child.stdin.end();
    server.close();
  }
})().catch(e=>{console.error(e);for(const child of sessions)child.kill();server.close();process.exitCode=1});
