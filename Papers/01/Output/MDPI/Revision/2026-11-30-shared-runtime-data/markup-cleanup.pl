use strict; use warnings;
# Shows the "shared data" renames as red strikeout + blue replacement and the
# old Data Availability Statement struck through, followed by the new one.
my $f = shift; local $/; open my $in, '<:raw', $f or die; my $t = <$in>; close $in;
my $bs = chr(92);
my $del = "${bs}DIFdel{shared data} ${bs}DIFadd{shared runtime data}";
my $n = 0;
$n += ($t =~ s/shared\s+\x5cDIFaddbegin\s+\x5cDIFadd\{runtime \}\x5cDIFaddend\s+data/$del/g);
$n += ($t =~ s/shared\s+\x5cDIFadd\{runtime \}data/$del/g);
print "renames: $n\n"; die "expected 5\n" unless $n == 5;
my $das = q(\dataavailability{\DIFdel{The data supporting the findings of this study are available from the corresponding author upon reasonable request.} \DIFadd{No external, third-party, or public datasets were used in this study; the term ``shared runtime data'' denotes signals exchanged between software tasks at runtime. The source code of the case-study application is publicly available in the GitLab repository eds\_application at }{\color{blue}\url{https://gitlab.com/heaven1925/eds_application}}\DIFadd{. Other data supporting the findings of this study are available from the corresponding author upon reasonable request.}});
my $c = ($t =~ s/^\x5cdataavailability\{.*$/$das/m); die "das\n" unless $c;
open my $out, '>:raw', $f or die; print $out $t; close $out; print "ok\n";
