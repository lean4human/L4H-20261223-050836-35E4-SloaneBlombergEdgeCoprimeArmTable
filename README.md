# Blomberg’s corrected table for the arm starting at two in Sloane’s edge-coprime spiral

## Original statement

Put $2,3,4,5$ clockwise in the upper right, lower right, lower left and upper left cells around one vertex of a square grid. Each number starts an arm. The arm starting at $2$ moves right one cell, down three, left five, up seven, then right nine, continuing clockwise with successive odd run lengths. Rotate this path about the common vertex by one, two and three clockwise quarter turns for the other arms.

Extend the arms one cell at a time in the repeating order $2,3,4,5$. At each new cell put the least integer greater than $1$ that has not been used anywhere on the grid and is coprime to every number already in a cell sharing an edge with it. Diagonals impose no condition.

Read the arm that starts at $2$, counting its starting cell as its first term. The first $10000$ terms match the second column of Lars Blomberg’s table linked in A257335. The target stores these terms in order in 100 rows, each containing 100 fields. Each field consists of three base-52 digits, most significant first, using A through Z for 0 through 25 and a through z for 26 through 51. For example, AAC denotes two. The first $57$ terms are

    2, 7, 10, 19, 15, 31, 20, 27, 32, 39, 38, 51
    50, 61, 56, 65, 64, 75, 74, 83, 78, 95, 86, 91
    94, 107, 100, 117, 110, 119, 114, 137, 120, 139, 126, 149
    142, 155, 152, 163, 156, 173, 165, 191, 170, 193, 182, 199
    186, 205, 196, 215, 204, 223, 210, 233, 222

The corrected tables for all four arms give the following first nine rounds in placement order, starting with the seeds. In the third round the last label is $17$. The old drawing has $15$ next to $6$, violating coprimality.

     2,  3,  4,  5
     7,  8,  9,  6
    10, 11, 13, 17
    19, 14, 23, 12
    15, 25, 16, 29
    31, 22, 35, 18
    20, 21, 24, 37
    27, 26, 41, 28
    32, 33, 30, 43

## Source or original work

N. J. A. Sloane entered A257335 in April 2015. Lars Blomberg corrected terms four through eight and extended the table through term ten thousand. The four corrected lists supply the first nine rounds.

## Definitions and assumptions

The grid is infinite in all directions. Each new label must differ from every earlier label, including labels on other arms.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Four spiral arms with coprime edge neighbours starting at two, three, four and five

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A257/A257335.seq

Paper 6b2b3cf648baa47a9b8b32ca / 3 / root

SHA-256: 4e31ea97fd10a1abfccd9a7d7867cfcbb5b37ab17e6edfdc5677fc5d51479386

OEIS A257335, revision fifteen, lines two to nine, eleven, thirteen and sixteen to eighteen, printed terms, corrected first nine rounds and full table for the arm starting at two

%S A257335 2,7,10,19,15,31,20,27,32,39,38,51,50,61,56,65,64,75,74,83,78,95,86,
%T A257335 91,94,107,100,117,110,119,114,137,120,139,126,149,142,155,152,163,
%U A257335 156,173,165,191,170,193,182,199,186,205,196,215,204,223,210,233,222
%N A257335 Construct spiral of numbers on square grid as in Comments; sequence gives terms along the "2" arm.
%C A257335 Place numbers 2,3,4,5 clockwise around a grid point (see illustration in "Spiral" link). Divide grid into four spiral arms.
%C A257335 Extend each arm one step at a time, in rotation: first the 2 arm, then the 3 arm, then the 4 arm, then the 5 arm, then the 2 arm, etc.
%C A257335 Rule for extending: next term in arm is smallest number such that each cell in the grid is relatively prime to its four (N,S,E,W) neighbors. Every term in the entire grid must be different.
%C A257335 The four arms are A257335, A257336, A257337, A257338.
%C A257335 Conjecture: every number > 1 appears in one of the four arms.
%H A257335 Lars Blomberg, <a href="/A257335/b257335.txt">Table of n, a(n) for n = 1..10000</a>
%H A257335 Popular Computing (Calabasas, CA), <a href="/A257321/a257321.png">Problem 146: Gcd</a>, Vol. 4 (No. 45, Dec 1976), page PC45-4.
%H A257335 N. J. A. Sloane, <a href="/A257335/a257335.png">Spiral showing initial terms of A257335-A257338</a>
%Y A257335 Cf. A064413, A257321-A257340.
%K A257335 nonn
%O A257335 1,1
%A A257335 _N. J. A. Sloane_, Apr 21 2015
%E A257335 Corrected a(4)-a(8) and more terms from _Lars Blomberg_, Apr 28 2015
