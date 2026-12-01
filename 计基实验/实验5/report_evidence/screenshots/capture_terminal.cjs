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
  {
    "name": "01_run",
    "commands": [
      "./main_sub",
      "printf 'exit_code=%d\\n' $?",
      "cmp 01_run.txt 02_run_reverse.txt && cmp 01_run.txt 03_run_static.txt && cmp 01_run.txt 03_run_lazy.txt && cat 16_validation.txt"
    ]
  },
  {
    "name": "02_globals_assembly",
    "commands": [
      "sed -n '8,39p' main.s"
    ]
  },
  {
    "name": "03_nops_locals",
    "commands": [
      "objdump -dr --start-address=0x10d --stop-address=0x15a main.o"
    ]
  },
  {
    "name": "04_function_calls",
    "commands": [
      "objdump -dr --start-address=0x1a4 --stop-address=0x1e1 main.o"
    ]
  },
  {
    "name": "05_sections",
    "commands": [
      "readelf -SW main.o"
    ]
  },
  {
    "name": "06_data_bss",
    "commands": [
      "readelf -x .data main.o",
      "readelf -sW main.o | awk 'NR==3 || $7==3 || $7==4'",
      "readelf -x .bss main.o"
    ]
  },
  {
    "name": "07_pointer_relocations",
    "commands": [
      "readelf -x .data.rel.local -x .data.rel main.o",
      "readelf -rW main.o | sed -n '/Relocation section.*rela.data.rel.local/,/Relocation section.*rela.debug_info/p' | head -n -1"
    ]
  },
  {
    "name": "08_string_table",
    "commands": [
      "readelf -p .strtab main.o"
    ]
  },
  {
    "name": "09_text_bytes",
    "commands": [
      "readelf -x .text main.o | tail -n 11",
      "objdump -dr --start-address=0x1a4 --stop-address=0x1cb main.o"
    ]
  },
  {
    "name": "10_text_relocations",
    "commands": [
      "readelf -rW main.o | sed -n '/Relocation section.*rela.text/,/Relocation section.*rela.data.rel.local/p' | head -n -1"
    ]
  },
  {
    "name": "11_symbols",
    "commands": [
      "readelf -sW main.o"
    ]
  },
  {
    "name": "12_rodata_printf",
    "commands": [
      "readelf -x .rodata main.o",
      "objdump -dr --start-address=0x186 --stop-address=0x1a4 main.o"
    ]
  },
  {
    "name": "13_link_order",
    "commands": [
      "nm -n main_sub | grep -E ' (fcount|fsub|main|fadd|check_gcc_condition|init_gv1|extern_int|uninit_gv2|count\\.0)$'",
      "nm -n sub_main | grep -E ' (fcount|fsub|main|fadd|check_gcc_condition|init_gv1|extern_int|uninit_gv2|count\\.0)$'"
    ]
  },
  {
    "name": "14_before_after_link",
    "commands": [
      "objdump -dr --start-address=0x1a4 --stop-address=0x1cb main.o",
      "objdump -d --start-address=0x136d --stop-address=0x1394 main_sub"
    ]
  },
  {
    "name": "15_static_dynamic",
    "commands": [
      "stat -c '%n: %s bytes' main_sub main_static",
      "readelf -h main_sub main_static | grep -E 'File:|Type:'",
      "readelf -l main_sub main_static | grep -E 'File:|INTERP|DYNAMIC|interpreter'",
      "readelf -d main_sub main_static | grep -E 'File:|NEEDED|BIND_NOW|FLAGS_1|no dynamic'",
      "cmp 01_run.txt 03_run_static.txt && echo STATIC_OUTPUT_MATCHES"
    ]
  },
  {
    "name": "16_printf_dynamic",
    "commands": [
      "readelf -rW main_sub | grep -E 'Offset|printf'",
      "readelf -d main_sub | grep -E 'NEEDED|BIND_NOW|FLAGS_1'",
      "objdump -d -j .plt.sec main_sub | sed -n '/<printf@plt>/,+3p'",
      "ldd ./main_sub"
    ]
  },
  {
    "name": "17_printf_now",
    "commands": [
      "gdb -q -batch -x binding.gdb ./main_sub"
    ]
  },
  {
    "name": "18_printf_lazy",
    "commands": [
      "gdb -q -batch -x binding.gdb ./main_lazy"
    ]
  },
  {
    "name": "19_elf_header",
    "commands": [
      "readelf -h main.o"
    ]
  },
  {
    "name": "20_exec_symbols",
    "commands": [
      "readelf -sW main_sub | sed -n '/Symbol table.*symtab/,$p' | awk 'NR<=2 || $8 ~ /^(main$|fcount$|fsub$|fadd$|check_gcc_condition$|init_|uninit_|extern_int$|gv$|count[.]0$|printf@)/'"
    ]
  }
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
