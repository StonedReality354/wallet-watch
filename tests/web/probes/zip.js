async function probe(){q('#sampledlg')?.open&&q('#sampledlg').close();const G='Excel unpacking limits';
let f=await bigWorkbook('one.xlsx',[400]);let r=await pick([f],120);check(G,`${Math.round(f.size/1024)} KB workbook unpacking to 400 MB refused`,r.how==='refused'&&!r.errors.length,`${r.ms} ms, ${r.text.slice(0,70)}`);
f=await bigWorkbook('three.xlsx',[40,40,40]);r=await pick([f],120);check(G,'three 40 MB sheets (120 MB in total) refused',r.how==='refused'&&!r.errors.length,`${r.ms} ms, ${r.text.slice(0,70)}`);
const rnd=crypto.getRandomValues(new Uint8Array(50000));r=await pick([new File([new Uint8Array([0x50,0x4B,3,4]),rnd],'c.xlsx')]);check(G,'corrupt workbook refused',r.how==='refused'&&!r.errors.length,r.text.slice(0,70));
if(performance.memory)note(G,'memory used after the tests',Math.round(performance.memory.usedJSHeapSize/1048576)+' MB')}
