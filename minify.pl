#!/usr/bin/perl
# Conservative minifier for pset.htm — no renaming, no statement joining,
# so it cannot change behaviour. It only removes what the browser ignores:
# comments, indentation, blank lines and redundant CSS whitespace.
use strict;
use warnings;

sub mincss {
  my $c = shift;
  $c =~ s{/\*.*?\*/}{}gs;          # comments
  $c =~ s/\s+/ /g;                 # runs of whitespace -> one space
  $c =~ s/\s*([{};,>])\s*/$1/g;    # no space around punctuation
  $c =~ s/:\s+/:/g;                # "padding: 2px" -> "padding:2px"
  $c =~ s/;\}/}/g;                 # drop the last semicolon in a block
  $c =~ s/^\s+|\s+$//g;
  return $c;
}

sub minjs {
  my $j = shift;
  my (@out, $inblock);
  for my $line (split /\n/, $j) {
    if ($inblock) {
      next unless $line =~ m{\*/};
      $line =~ s{^.*?\*/}{};
      $inblock = 0;
    }
    while ($line =~ m{/\*}) {                 # block comments
      if ($line =~ m{/\*.*?\*/}) { $line =~ s{/\*.*?\*/}{}; }
      else { $line =~ s{/\*.*$}{}; $inblock = 1; last; }
    }
    # trailing // comment, only on lines with no quotes at all, so a URL
    # or a string containing "//" is never touched
    $line =~ s{\s*//.*$}{} if $line !~ /["'`]/ && $line =~ m{//};
    $line =~ s/^\s+//;
    $line =~ s/\s+$//;
    next if $line eq '';
    push @out, $line;                          # newlines stay: ASI-safe
  }
  return join("\n", @out);
}

local $/;
my $h = <STDIN>;

$h =~ s{<style>(.*?)</style>}{"<style>" . mincss($1) . "</style>"}gse;
$h =~ s{<script>(.*?)</script>}{"<script>" . minjs($1) . "</script>"}gse;
$h =~ s{<!--.*?-->}{}gs;
$h =~ s/^[ \t]+//gm;
$h =~ s/\n{2,}/\n/g;

print $h;
