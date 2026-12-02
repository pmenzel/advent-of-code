$s = "roygbv";
$cur = 0;
$steps = 0;
while(<>) {
  chomp;
  while(/(.)/g) {
    $i = index($s,$1);
    $steps += ($i > $cur) ? $i - $cur : 6 - $cur + $i;
    $cur = $i;
  }
}
print $steps,"\n";
