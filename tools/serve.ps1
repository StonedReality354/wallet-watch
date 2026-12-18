param([string]$Root,[int]$Port=8765)
# Serves only dist/index.html and sample-data/*.pdf from $Root, on 127.0.0.1 only.
$l=[Net.HttpListener]::new();$l.Prefixes.Add("http://127.0.0.1:$Port/");$l.Start()
while($l.IsListening){$c=$l.GetContext();$p=$c.Request.Url.AbsolutePath.TrimStart('/')
  $f=$null;if($p -eq '' -or $p -eq 'index.html'){$f=Join-Path $Root 'dist\index.html';$t='text/html; charset=utf-8'}elseif($p -match '^sample-data/[a-z0-9_-]+\.pdf$'){$f=Join-Path $Root $p;$t='application/pdf'}
  if($f -and (Test-Path $f)){$b=[IO.File]::ReadAllBytes($f);$c.Response.ContentType=$t;$c.Response.OutputStream.Write($b,0,$b.Length)}else{$c.Response.StatusCode=404}
  $c.Response.Close()}
