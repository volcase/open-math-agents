# An equilateral triangle for 27 and 28 equal circles

A computer-assisted proof for the k = 7 instance of the Erdős–Oler conjecture gives the same minimum center-triangle side, six center spacings, for 27 and 28 points. The 28-site triangular array with one site omitted attains the minimum for 27. The general conjecture remains open.

[Download the complete proof packet](./Triangle27-proof.zip?raw=true). Start with Triangle27/README.md inside the archive. The packet contains the mathematical argument, source code, Lean files, checksums, coverage log and replay instructions. Its SHA-256 is `9ff33378b004060860f4c0ccb1eea34730a07616eaa9408117578e2b48f4171f`.

The exhaustive lower-bound computation runs outside Lean. Lean checks the construction, the reduction and several exclusion rules. The coverage audit accounted for all 38,567,100 choices, with zero unresolved cases. External peer review is pending.

[Parent problem on Left to Solve](https://lefttosolve.com/p/wp-erdos-oler-conjecture)