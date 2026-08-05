#!/usr/bin/env perl 
use strict; 
use warnings; 
use Net::DNS; 
use IO::Socket::INET; 
print "Enter target domain (e.g., example.com): "; 
my $target = <STDIN>; 
chomp($target); 
print "\nTargeting Domain: $target\n\n"; 
print "[*] Querying DNS MX Records...\n"; 
my $resolver = Net::DNS::Resolver->new; 
my $mx_query = $resolver->query($target, 'MX'); 
if ($mx_query) { 
    foreach my $rr ($mx_query->answer) { 
        next unless $rr->type eq 'MX'; 
        print "    -^> Mail Server: " . $rr->exchange . " (Pref: " . $rr->preference . ")\n"; 
    } 
} else { print "    -^> No MX records found.\n"; } 
print "\n[*] Checking Web Port Availability...\n"; 
my @ports = (80, 20, 23, 25, 49, 53, 67, 68, 69, 88, 110, 111, 119, 123, 135, 137, 138, 139, 143, 161, 162, 179, 389, 445, 465, 514, 515, 520, 548, 554, 587, 631, 636, 873, 902, 989, 990, 993, 995, 1433, 1521, 1723, 3306, 3389, 5432, 5900, 443, 21, 22, 8080); 
foreach my $port (@ports) { 
    my $socket = IO::Socket::INET->new(PeerAddr => $target, PeerPort => $port, Proto => 'tcp', Timeout => 2); 
    if ($socket) { print "    -^> Port $port: OPEN\n"; close($socket); } 
    else { print "    -^> Port $port: CLOSED/FILTERED\n"; } 
} 
