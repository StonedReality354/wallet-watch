const check=(group,name,ok,detail='')=>__o.checks.push({group,name,ok:!!ok,detail:String(detail).slice(0,300)});
const note=(group,name,detail)=>__o.info.push({group,name,detail:String(detail).slice(0,300)});
const shut=()=>{for(const d of document.querySelectorAll('dialog[open]'))d.close()};
const enc=s=>new TextEncoder().encode(s);
const b64=s=>{const b=atob(s),u=new Uint8Array(b.length);for(let i=0;i<b.length;i++)u[i]=b.charCodeAt(i);return u};
const lag=async()=>{const t=performance.now();await sleep(0);return Math.round(performance.now()-t)};
const noteText=()=>((q('#msg')?.textContent||'')+' '+(q('#srcnote')?.textContent||'')+' '+(q('#pdfsum')?.textContent||'')).replace(/\s+/g,' ').trim();
async function pick(files,secs=30){shut();if(q('#srcnote'))q('#srcnote').textContent='';if(q('#msg'))q('#msg').textContent='';if(q('#pdfsum'))q('#pdfsum').textContent='';
  const A=()=>acctById(active).tx,old=new Set(A()),before=totalTx(),t0=performance.now(),e0=__o.err.length,inp=q('#file'),dt=new DataTransfer();files.forEach(f=>dt.items.add(f));inp.files=dt.files;inp.dispatchEvent(new Event('change',{bubbles:true}));
  let how='none';for(let i=0;i<secs*4;i++){await sleep(250);const d=q('#pdfdlg'),s=q('#pdfsum').textContent;
    if(d.open&&s&&!/^Reading/.test(s)){how=q('#pdfrows').children.length?'review':'refused';break}if(totalTx()!==before){how='imported';break}
    if(i>3&&/couldn|can’t|isn’t|no rows|not a valid|no spending|Couldn/i.test(noteText())){how='refused';break}}
  return {how,added:A().filter(t=>!old.has(t)),text:noteText(),ms:Math.round(performance.now()-t0),errors:__o.err.slice(e0),rows:q('#pdfrows').children.length,total:(q('#pdftot')?.textContent||'').replace(/\s+/g,' ')}}
function zipFile(ents,name){const out=[],cd=[];let off=0;const le=(n,b)=>{const a=[];for(let i=0;i<b;i++)a.push((n>>>(8*i))&255);return a};
  for(const e of ents){const nm=enc(e.name),h=new Uint8Array([0x50,0x4B,3,4,20,0,0,0,8,0,0,0,0,0,...le(e.crc,4),...le(e.data.length,4),...le(e.size,4),...le(nm.length,2),0,0,...nm]);
    cd.push(new Uint8Array([0x50,0x4B,1,2,20,0,20,0,0,0,8,0,0,0,0,0,...le(e.crc,4),...le(e.data.length,4),...le(e.size,4),...le(nm.length,2),0,0,0,0,0,0,0,0,0,0,0,0,...le(off,4),...nm]));out.push(h,e.data);off+=h.length+e.data.length}
  const cdl=cd.reduce((a,b)=>a+b.length,0);return new File([...out,...cd,new Uint8Array([0x50,0x4B,5,6,0,0,0,0,...le(ents.length,2),...le(ents.length,2),...le(cdl,4),...le(off,4),0,0])],name)}
const crcT=new Uint32Array(256).map((_,n)=>{let c=n;for(let k=0;k<8;k++)c=c&1?0xEDB88320^(c>>>1):c>>>1;return c>>>0});
const crc=(b,c=0xFFFFFFFF)=>{for(let i=0;i<b.length;i++)c=crcT[(c^b[i])&255]^(c>>>8);return c};
async function deflate(parts){const cs=new CompressionStream('deflate-raw'),w=cs.writable.getWriter();(async()=>{for(const p of parts)await w.write(p);await w.close()})();return new Uint8Array(await new Response(cs.readable).arrayBuffer())}
async function zipEntry(name,parts){if(typeof parts==='string')parts=[enc(parts)];let c=0xFFFFFFFF,size=0;for(const p of parts){c=crc(p,c);size+=p.length}return {name,data:await deflate(parts),crc:(c^0xFFFFFFFF)>>>0,size}}
async function bigWorkbook(name,sheetsMB){const k=sheetsMB.length,chunk=enc('<c t="s"><v>0</v></c>'.repeat(Math.floor(1048576/21)));
  const head=enc('<?xml version="1.0"?><worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><sheetData><row r="1">'),tail=enc('</row></sheetData></worksheet>');
  const ents=[await zipEntry('[Content_Types].xml','<?xml version="1.0"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"/>'),
    await zipEntry('xl/workbook.xml','<?xml version="1.0"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets>'+sheetsMB.map((_,i)=>`<sheet name="S${i+1}" sheetId="${i+1}" r:id="rId${i+1}"/>`).join('')+'</sheets></workbook>'),
    await zipEntry('xl/_rels/workbook.xml.rels','<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'+sheetsMB.map((_,i)=>`<Relationship Id="rId${i+1}" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet${i+1}.xml"/>`).join('')+'</Relationships>')];
  for(let i=0;i<k;i++)ents.push(await zipEntry(`xl/worksheets/sheet${i+1}.xml`,[head,...Array(sheetsMB[i]).fill(chunk),tail]));return zipFile(ents,name)}
