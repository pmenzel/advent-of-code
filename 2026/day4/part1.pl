$sum = 0;
while(<>) {
	chomp;
	print $_,"\n";
	#iterate over all prefixes $s of $_
	prefixloop: for($i=1; $i<=length; $i++) {
		#make a stack of prefixes, in which each ? is replaced by all possible letters roygbv
		@s = ();
		push(@s, substr($_,0,$i));
		while(scalar @s) {
			#print 'length(@s)=' . scalar @s ."\n";
			$c = shift(@s);
			#print "shifted $c\n";
			if($c =~ /\?/) {
				#print "$c Adding:".$` . 'r' . $',"\n";
				push(@s, $` . 'r' . $');
				push(@s, $` . 'o' . $');
				push(@s, $` . 'y' . $');
				push(@s, $` . 'g' . $');
				push(@s, $` . 'b' . $');
				push(@s, $` . 'v' . $');
			} else {
				# no more ? left in the prefix, so we can search the pattern, but first need to replace each char x by [x?]
				$c2 = $c;
				$c2 =~ s/(.)/[\1?]/g;
				$p = qr/$c2/;
				print "Testing $c2 = $p\n";
				# test if $p matches across the entire $_
				if($_ =~ m/$p++/) {
					$remainder = $';
					print "$c matched, remainder=$remainder\n";
					#replace ? in remainder by . and see if it matches the prefix of the pattern
					$remainder =~ s/\?/./g;
					$remainder_qr = qr/$remainder/;
					if(length($remainder) == 0 || length($remainder) < length($c) && $c =~ /^$remainder_qr/) {
						print "$c fits for $_, length=" . length($c). "\n";
						$sum += length($c);
						last prefixloop;
					}
				}
			}
		}
	}
	print "\n-------\n";
}
print($sum)
