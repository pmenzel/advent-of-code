
Part 1:
cat input.txt| sort | uniq -c | sort -n -k1,1 | tail -n3 | perl -lsane 'BEGIN{$s=1};$s*=$F[1] }{ print $s'

Part 2:

cat input.txt| sort | uniq -c | sort -n -k1,1 | head -n3 | perl -lsane 'BEGIN{$s=1};$s*=$F[1] }{ print $s'


