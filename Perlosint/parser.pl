#!/usr/bin/env perl 
use strict; 
use warnings; 
my $filename = 'dump.txt'; 
open(my $fh, '<', $filename) or die $!; 
print "--- Starting OSINT Data Extraction ---\n"; 
while (my $line = <$fh>) { 
    if ($line =~ /([a-zA-Z0-9._%%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/) { print "[EMAIL FOUND] $1\n"; } 
    if ($line =~ /(\b(?:[0-9]{1,3}\.){3}[0-9]{1,3}\b)/) { print "[IP FOUND]    $1\n"; } 
} 
close($fh); 
print "--- Extraction Complete ---\n"; 
