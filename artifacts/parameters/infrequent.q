/ Input is distinct symbols in ascending quote-count order.
/ Keep the historical 980 + 20 workload when it fits. On smaller
/ universes use the second decile, with at least one intentional miss.
infrequentSet:{[syms]
  n:count syms;
  if[0=n;'"empty quote universe"];
  start:n div 10;
  hits:$[980<=n-start;980;1|start];
  misses:1|(hits+24) div 49;
  real:syms start+til hits;
  / Misses cannot match even when the database contains a reserved name.
  dummy:(`$("taqmiss",/:string til n+misses)) except syms;
  real,misses#dummy}
