async function probe(){q('#sampledlg')?.open&&q('#sampledlg').close();
for(const ext of ['csv','ofx','qif','xlsx','pdf']){const fs=Object.keys(FILES).filter(n=>n.endsWith('.'+ext)).slice(0,12).map(n=>new File([b64(FILES[n])],n));
  const r=await pick(fs,60);check('Sample statements',`12 ${ext.toUpperCase()} files read the same`,r.how==='review'&&/538 selected/.test(r.total)&&/\$39,081\.21 out/.test(r.total)&&/\$44,090\.00 in/.test(r.total)&&!r.errors.length,`${r.total} | ${r.ms} ms ${r.errors.join(';')}`);shut()}}
