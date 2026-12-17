/ Run from the repository root with q test/infrequent.q.
\l artifacts/parameters/infrequent.q
checkSet:{[n;hits;misses]
  syms:`$string til n;
  s:infrequentSet syms;
  if[not (hits+misses)=count distinct s;'"wrong set size"];
  if[not (hits+misses)=count s;'"duplicate instruments"];
  if[not (s inter syms)~syms (n div 10)+til hits;'"wrong frequency ranks"]}
runChecks:{[unused]
  if[not "empty quote universe"~@[infrequentSet;`symbol$();{x}];'"empty input"];
  checkSet[1;1;1];
  checkSet[5;1;1];
  checkSet[89;8;1];
  checkSet[400;40;1];
  checkSet[413;41;1];
  checkSet[1087;108;2];
  checkSet[1088;980;20];
  checkSet[26396;980;20];
  if[not 1=count (infrequentSet `taqmiss0`abc) inter `taqmiss0`abc;'"miss collision"]}
@[runChecks;();{-2 x;exit 1}]
-1 "infrequent sets passed"
exit 0
