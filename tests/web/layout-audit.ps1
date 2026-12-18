param([int[]]$Widths = @(412, 1280), [string]$Stages = "csv,pdf,ui,export", [string]$Html = (Join-Path (Split-Path (Split-Path $PSScriptRoot)) "dist\index.html"), [int]$Limit = 300)
$sp = Join-Path $env:TEMP "ww-tests"; New-Item -ItemType Directory -Force $sp | Out-Null
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$root = Split-Path (Split-Path $PSScriptRoot)
$files = @()
foreach ($f in Get-ChildItem "$root\sample-data\*.csv") { $files += @{ name = $f.Name; text = [IO.File]::ReadAllText($f.FullName) } }
foreach ($f in (Get-ChildItem "$root\sample-data\*.pdf")) { $files += @{ name = $f.Name; b64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($f.FullName)) } }
$csvs = $files | Where-Object { $_.text } ; $pdfs = $files | Where-Object { $_.b64 }
$batches = @(($csvs | ConvertTo-Json -Compress -Depth 3), (@($pdfs | Select-Object -First 12) | ConvertTo-Json -Compress -Depth 3), (@($pdfs | Select-Object -Skip 12) | ConvertTo-Json -Compress -Depth 3))
$page = [IO.File]::ReadAllText($Html, [Text.Encoding]::UTF8)
$early = @'
<script>window.__err=[];addEventListener('error',e=>__err.push('error: '+(e.message||e.type)+' @'+(e.lineno||'')),true);addEventListener('unhandledrejection',e=>__err.push('rejection: '+(e.reason&&e.reason.stack||e.reason)));const __ce=console.error;console.error=(...a)=>{__err.push('console: '+a.join(' '));__ce(...a)};window.__dl=[];window.__bs=new Map();{const co=URL.createObjectURL;URL.createObjectURL=function(o){const u=co.call(URL,o);if(o&&o.size!=null)__bs.set(u,o.size);return u}}const __ac=HTMLAnchorElement.prototype.click;HTMLAnchorElement.prototype.click=function(){if(this.download){const n=this.download,h=this.href;__dl.push({name:n,size:__bs.has(h)?__bs.get(h):-1});const r=__dl[__dl.length-1];if(h.startsWith("blob:"))fetch(h).then(x=>x.blob()).then(b=>r.size=b.size).catch(()=>{});return}return __ac.call(this)};</script>
'@
$late = @"
<script>
const B=[$($batches -join ',')],ST='$Stages'.split(',');
const sleep=ms=>new Promise(r=>setTimeout(r,ms)),log=[],q=s=>document.querySelector(s),vis=e=>e&&e.offsetParent!==null;
const step=async(name,fn)=>{const n=__err.length;try{await fn()}catch(e){__err.push(name+' threw: '+e.message)};if(__err.length>n)log.push(name+': '+__err.slice(n).join(' | '))};
async function importBatch(list,label){for(let i=0;i<60&&q("#pdfdlg").open;i++)await sleep(250);if(q("#pdfdlg").open)log.push(label+": previous review dialog still open");window.importFilesFromApp(list,0);let pw=0;for(let i=0;i<240;i++){await sleep(500);if(q('#pwdlg').open){pw++;q('#pwskip').click();continue}if(q('#pdfdlg').open&&(!q('#pdfacts').hidden||!q('#pdfclosebar').hidden))break}if(pw)log.push(label+': password prompts skipped: '+pw);
  const d=q('#pdfdlg');if(!d.open){log.push(label+': review dialog never opened');return}
  const n=d.querySelectorAll('#pdfrows .prow').length,sum=(q('#pdfsum')||{}).textContent||'';log.push(label+': '+n+' rows; '+sum.slice(0,160));
  const btn=[d.querySelector('#pdfadd'),d.querySelector('#pdfreplace')].find(b=>b&&vis(b))||[...d.querySelectorAll('button')].find(b=>vis(b)&&/^(Import|Add to my data|Add)/.test(b.textContent.trim()));if(!btn)log.push(label+": no import button");else if(btn.disabled)log.push(label+": nothing new to import");else btn.click();await sleep(800);for(let i=0;i<40&&d.open;i++){if(i===8){const c=[q("#pdfcancel"),q("#pdfclose")].find(b=>b&&vis(b));if(c)c.click();else d.close()}await sleep(250)}if(d.open)log.push(label+": review dialog would not close")}
async function run(){await sleep(1500);
  if(ST.includes('csv'))await step('import csv',()=>importBatch(B[0],'12 CSVs'));
  if(ST.includes('pdf'))await step('import pdf',()=>importBatch(B[1],'12 PDFs'));
  log.push('after import: '+[...document.querySelectorAll('.big,.kpi .v,#kpis .v')].slice(0,4).map(e=>e.textContent).join(' | '));
  if(ST.includes('ui')){await step('presets',async()=>{for(const b of document.querySelectorAll('[data-preset],#presets button')){b.click();await sleep(60)}});
  await step('settings open',async()=>{q('#opensettings').click();await sleep(300)});
  await step('languages',async()=>{for(const b of document.querySelectorAll('#langs [data-lang],#langs button')){b.click();await sleep(150)}const en=[...document.querySelectorAll('#langs [data-lang],#langs button')].find(b=>/English/.test(b.textContent));if(en)en.click();await sleep(150)});
  await step('settings buttons',async()=>{for(const b of [...document.querySelectorAll('#settings button')].filter(b=>vis(b)&&!/delete|remove|wipe|erase|lock|exit|reset/i.test(b.textContent+b.id+(b.getAttribute('aria-label')||'')))){b.click();await sleep(40);for(const d of document.querySelectorAll('dialog[open]'))d.close()}});
  await step('back to dashboard',async()=>{window.appBack();await sleep(300)});
  await step('dashboard buttons',async()=>{const bs=[...document.querySelectorAll('#dash button')].filter(b=>vis(b)&&!/delete|remove|wipe|erase|reset|clear|undo|^exp/i.test(b.textContent+b.id+(b.getAttribute('aria-label')||'')));log.push('dashboard buttons clicked: '+bs.length);
    for(const b of bs){if(!b.isConnected||!vis(b))continue;b.click();await sleep(30);for(const d of document.querySelectorAll('dialog[open]'))window.appBack();await sleep(10)}});
  }if(ST.includes('export'))await step('export',async()=>{q("#expbtn").click();await sleep(200);if(!q("#expdlg").open)log.push("export dialog did not open (arranging="+(q("#arrange").getAttribute("aria-pressed"))+", open dialogs="+[...document.querySelectorAll("dialog[open]")].map(d=>d.id).join("/")+")");const fm=[...document.querySelectorAll('#expfmt [role=radio],#expfmt button')];log.push('export formats: '+fm.map(b=>b.textContent.trim()).join(','));
    for(const f0 of fm.map(x=>x.dataset.f)){if(!q("#expdlg").open){q("#expbtn").click();await sleep(200)}const b=q('#expfmt [data-f="'+f0+'"]');b.click();await sleep(50);const n0=__dl.length;q("#expform").requestSubmit();let k=0;for(;k<3000&&__dl.length===n0&&!q("#experr").textContent;k++)await sleep(100);if(__dl.length===n0)log.push("export "+b.textContent.trim()+": no file"+(q("#experr").textContent?" ("+q("#experr").textContent+")":" after 300 s"));for(let i=0;i<3000&&typeof exo!=="undefined"&&exo.busy;i++)await sleep(100)}await sleep(300);log.push("export files: "+__dl.map(f=>f.name.split(".").pop()+(f.size>0?"":" EMPTY")).join(","));const e=q('#experr');if(e&&e.textContent)log.push('export error text: '+e.textContent);q('#expdlg').close()});
  await step('appBack all',async()=>{for(let i=0;i<4;i++){window.appBack();await sleep(100)}});
  const ov=[...document.querySelectorAll('.panel')].filter(p=>p.scrollWidth>p.clientWidth+2).map(p=>(p.querySelector('h2')||{}).textContent);
  log.push('panels overflowing: '+(ov.join(', ')||'none'));
  const pre=document.createElement('pre');pre.id='AUDIT';pre.textContent=JSON.stringify({w:innerWidth,errors:__err.slice(0,25),log});document.body.appendChild(pre)}
addEventListener('load',()=>run());
</script></body>
"@
$i = $page.IndexOf('<script'); $page = $page.Substring(0, $i) + $early + $page.Substring($i)
$j = $page.LastIndexOf('</body>'); $page = $page.Substring(0, $j) + $late + $page.Substring($j + 7)
[IO.File]::WriteAllText("$sp\audit-$PID.html", $page, [Text.UTF8Encoding]::new($false))
foreach ($w in $Widths) {
  $prof = "$sp\edgeaudit$w"; Remove-Item -Recurse -Force $prof -ErrorAction SilentlyContinue
  $out = "$sp\audit-out$w.txt"; Remove-Item $out -ErrorAction SilentlyContinue
  $pr = Start-Process -FilePath $edge -ArgumentList @('--headless=new','--disable-gpu','--no-first-run',"--user-data-dir=$prof",'--virtual-time-budget=1500000','--disable-sync','--disable-background-networking','--disable-component-update','--disable-extensions','--disable-default-apps','--no-default-browser-check',"--window-size=$w,1600",'--dump-dom',("file:///" + ("$sp\audit-$PID.html" -replace '\\', '/'))) -RedirectStandardOutput $out -RedirectStandardError "$out.err" -PassThru -WindowStyle Hidden
  if (-not $pr.WaitForExit($Limit * 1000)) { Stop-Process -Id $pr.Id -Force; Get-CimInstance Win32_Process -Filter "Name='msedge.exe'" | Where-Object { $_.CommandLine -like "*edgeaudit$w*" } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }; "w=${w} stages=${Stages}: TIMED OUT after $Limit s"; Start-Sleep 2; Remove-Item -Recurse -Force $prof -ErrorAction SilentlyContinue; continue }
  $dom = Get-Content $out -Raw -Encoding UTF8
  $m = [regex]::Match($dom, '<pre id="AUDIT">([\s\S]*?)</pre>')
  if ($m.Success) { [System.Net.WebUtility]::HtmlDecode($m.Groups[1].Value) } else { "w=${w}: no result" }
  Remove-Item -Recurse -Force $prof -ErrorAction SilentlyContinue
}
Remove-Item "$sp\audit-$PID.html"
