while(<>) {
	chomp;
	print $_,"\n";
	#iterate over all prefixes $s of $_
	prefixloop: for($i=1; $i<=length; $i++) {
		#make a stack of prefixes, in which each ? is replaced by all possible letters roygbv
		$p = substr($_,0,$i);
		print "Testing prefix $p on " . substr($_,$i)  . "\n";
		$c_r = $i;
		$c_p = 0;
		while($c_r < length($_)) {
			$char_in_p = substr($p, $c_p, 1);
			$char_in_r = substr($_, $c_r, 1);
			print "Comparing $char_in_p to $char_in_r: ";
			if($char_in_p eq '?' and $char_in_r eq '?') {
				$c_p++;
				if($c_p == length($p)) {$c_p = 0;}
				$c_r++;
				print "match ? ?\n";
				next;
			}
			if($char_in_p ne '?' and $char_in_r eq '?') {
				$c_p++;
				if($c_p == length($p)) {$c_p = 0;}
				$c_r++;
				print "match ? x\n";
				next;
			}
			if($char_in_p eq '?') {
				print "Replacing $char_in_p with $char_in_r\n";
				substr($p, $c_p, 1) = $char_in_r;
				$char_in_p = $char_in_r;
			}
			if($char_in_p ne $char_in_r) {
				print "no match\n";
				next prefixloop;
			} else {
				print "match\n";
			}
			$c_p++;
			if($c_p == length($p)) {$c_p = 0;}
			$c_r++;
		}
		print "$p worked!\n";
		$sum += length($p);
		last prefixloop;
	}
}
print "sum=$sum \n";
