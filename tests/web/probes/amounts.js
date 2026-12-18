async function probe(){q('#sampledlg')?.open&&q('#sampledlg').close();const G='Amount reading';
const NUM=[['1234.56',1234.56],['1,234.56',1234.56],['1.234,56',1234.56],['1 234,56',1234.56],['1\u00a0234,56',1234.56],["1'234.50",1234.5],['12,345,678.90',12345678.9],['1.234.567,89',1234567.89],
  ['1,23,456.78',123456.78],['1234,5',1234.5],['0.5',0.5],['.75',0.75],['-54.20',-54.2],['(54.20)',-54.2],['54.20-',-54.2],['54.20 DR',-54.2],['$1,000',1000],['€1.000,00',1000],
  ['1e3',1000],['-1.5E-2',-0.015],['1,2,3,4',NaN],['1,2345,6',NaN],['1.2.3',NaN],['12,34.56',NaN],['1,234,56',NaN],['1.23.456',NaN],['99999999999999999999',NaN],['1e20',NaN],['-1e308',NaN]];
for(const [s,want] of NUM){const got=num(s);check(G,`num("${s}")`,Number.isNaN(want)?Number.isNaN(got):got===want,`got ${got}, want ${want}`)}
for(const [s,want] of [['12.500',12.5],['1,234.500',1234.5],['1.234',1.234]]){const got=num(s,true);check(G,`num("${s}") with 3 decimals`,got===want,`got ${got}, want ${want}`)}
for(const [s,want] of [['1234.5',1234.5],['1234,5',1234.5],['1,234.50',1234.5],['1.234,50',1234.5],['150',150],['1,2,3,4',NaN],['99999999999999',NaN]]){const got=parseAmt(s);check(G,`typed amount "${s}"`,Number.isNaN(want)?Number.isNaN(got):got===want,`got ${got}`)}
const C='CSV reading',j=x=>JSON.stringify(x);
let r=parseCSV('Date,Description,Amount\n2026-11-01,"unclosed,-5\n2026-11-02,ok,-3\n2026-11-03,"a ""q"" b",-2\n');
check(C,'stray quote keeps the following rows',r.length===4&&r[2][1]==='ok'&&r[3][1]==='a "q" b',j(r));
r=parseCSV('Date,Description,Amount\n2026-11-01,Joe"s cafe,-5\n');check(C,'quote inside a word kept',r[1][1]==='Joe"s cafe',j(r));
r=parseCSV('a,"line1\nline2",c\n1,2,3\n');check(C,'quoted text over two lines still works',r.length===2&&r[0][1]==='line1\nline2',j(r));
r=parseCSV('a,"b,c","d ""e"""\n1,2,3\n');check(C,'quoted commas and doubled quotes',r[0][1]==='b,c'&&r[0][2]==='d "e"',j(r))}
