# Extremal lattices from quantum stabilizer codes

**Eric Kubischta and Ian Teixeira** · Research announcement · 23 December 2026

[Three-page announcement](StabilizerLattices.pdf) · [LaTeX](StabilizerLattices.tex) · [Catalogue](catalogue.csv) · [Magma](CheckAll.m) · [Sources](SOURCES.md)

One quantum stabilizer code gives six pairwise nonisometric extremal even unimodular lattices in rank 72, including Nebe’s lattice and five new classes. In rank 48 we obtain a fifth class. The construction attains the extremal minimum for 62 pairs of level and rank across ten levels.

In rank 64, the [115-bit generator](rank64/README.md) gives an explicit family of $2^{115}$ lattices from one code. The larger bound of more than $2^{537}$ classes uses King’s mass formula. In rank 88 one code gives $2^{182}$ classes, and a larger explicit family gives more than $2^{256}$. The odd unimodular examples have 49 distinct kissing numbers in rank 64 and 91 in rank 70.

**What the certificates establish.** The Gram matrices, Magma scripts and [comparison arguments](checks/README.md) establish minimum six for the fifth rank-48 lattice and distinguish it from its four predecessors. They also establish minimum eight and pairwise nonisometry for the six rank-72 lattices. A [single parity test](rank64/README.md) establishes minimum six for every output of the rank-64 generator.

**Announced results.** The full paper will give the common stabilizer code in rank 72, the full automorphism group orders of the five new lattices and the classification by $A_5$ actions with involution trace $-24$. It will also give the general construction, the rank-48 normalizer calculation, the rank-64 nonisometry proof and the counting arguments. We expect to post it in late January 2027.

## Reproduce the calculations

Extract the complete archive into a writable folder. Open a terminal in the directory containing both [CheckAll.m](CheckAll.m) and `catalogue.csv`. Run all four stages with one command.

```sh
magma -n CheckAll.m
```

Alternatively, start a fresh Magma session in that directory and enter `load "CheckAll.m";`. The script closes that session.

The script enables assertions, stops on an error and records the Magma build and stage times in `CheckAll-*.log` in the same directory. A complete run prints `ALL INCLUDED MAGMA CHECKS PASSED`. Earlier messages refer to individual stages. The final stage enumerates 816,000 lines and may take considerable time and memory.

The four stages run the catalogue checks, the rank-48 comparison, the rank-72 comparisons and the rank-64 parity test. The script also matches all seven embedded Gram matrices to the catalogue, compares the two generator interfaces on 118 inputs, and checks the split between the two short shells in the common lattice. The [comparison arguments](checks/README.md) and the [parity argument](rank64/README.md) explain the deductions from these calculations. The two counts of kissing numbers for odd unimodular lattices are read from the catalogue.

### Individual commands

The following commands are useful for repeating one calculation. The rank-48 and rank-72 comparison scripts include the corresponding minimum checks.

| Goal | Directory | Command |
| --- | --- | --- |
| Check the seven headline forms and norm witnesses | [checks](checks/README.md) | `magma basic.m` |
| Verify minimum six in rank 48 | [checks](checks/README.md#rank-48) | `magma rank48.m` |
| Also run the tests distinguishing the fifth lattice | [checks](checks/README.md#rank-48) | `magma distinguish48.m` |
| Verify minimum eight for all six rank-72 lattices | [checks](checks/README.md#rank-72) | `magma rank72.m` |
| Run the graph and group checks for all 15 rank-72 pairs | [checks](checks/README.md#rank-72) | `magma distinguish72.m` |
| Exclude short vectors for all rank-64 inputs | [rank64](rank64/README.md) | `magma Parity64.m` |
| Generate a rank-64 Gram matrix | [rank64](rank64/README.md) | `load "Gram64.m";` in Magma |
| Check the full catalogue | Repository root | `magma verify.m` |

The seven [Gram matrices in Magma format](checks/Grams.m) can be loaded on their own. The [rank-72 comparison](checks/README.md#comparing-the-six-classes) uses four finite graphs, small symmetry groups and two [published results](SOURCES.md). The group orders computed from the graphs bound symmetries preserving three blocks. A Sylow argument extends the comparison to arbitrary lattice isometries.

To generate a rank-64 example, start Magma in `rank64/` and enter

```magma
load "Gram64.m";
G := Gram64Index(2026);
Determinant(G);
```

Each index from zero through $2^{115}-1$ selects a Gram matrix. The [generator](rank64/Gram64.m) checks structural properties and a norm-six witness. The [parity check](rank64/README.md) treats all indices at once. It stores 816,000 rows of length 64 and may be expensive. The bounds above $2^{185}$, $2^{509}$ and $2^{537}$ concern larger families.

## Find a matrix

The [catalogue](catalogue.csv) lists all **1,752 Gram matrices** by rank, level and parity. Each text file is a square array of integers. Coordinates are rows, the norm of $x$ is $xGx^{\mathsf T}$, and kissing numbers count both signs.

| Example | Gram matrices |
| --- | --- |
| Rank 48, minimum 6 | [Fifth lattice](grams/048/L01-048.txt) and [four comparison forms](grams/048) |
| Rank 72, minimum 8 | [A](grams/072/L01-072-A.txt), [B](grams/072/L01-072-B.txt), [C](grams/072/L01-072-C.txt), [D](grams/072/L01-072-D.txt), [G](grams/072/L01-072-G.txt), [Nebe](grams/072/L01-072-N.txt) |
| Rank 88, minimum 8 | [One example](grams/088/L01-088.txt) and [two reference recoveries](grams/088) |
| Level 2 | Ranks [56](grams/056/L02-056.txt), [60](grams/060/L02-060.txt), [72](grams/072/L02-072.txt) and [76](grams/076/L02-076.txt) |
| Further modular examples | [Level 3, rank 46](grams/046/L03-046.txt), [type 6b, rank 28](grams/028/L06-028.txt), [level 7, rank 22](grams/022/L07-022.txt) |
| Odd unimodular | [Rank 64, shadow minimum 6](grams/064/O64-00.txt) and [rank 70](grams/070) |

The 1,612 even and 140 odd matrices include comparison forms and different presentations. File counts can exceed class counts. The catalogue records announced minima and uses `NA` for unlisted kissing numbers. The status `below` means a smaller minimum than the extremal bound. In particular, [U96](grams/096/U96.txt) has minimum eight. [L01-112](grams/112/L01-112.txt) uses the [source’s minimum](SOURCES.md) and is outside the 62 pairs.

## Catalogue checks alone

Run from the repository root with assertions enabled.

```sh
magma verify.m
```

| Default check | Scope |
| --- | ---: |
| Dimensions, symmetry, parity, positive definiteness and determinant | 1,752 forms |
| Partial duals at all nontrivial divisors of the level | 526 maps on 488 forms |
| A vector of the stated norm | 1,739 diagonal entries and 12 [witness vectors](vectors) |
| Minimum by direct enumeration | 1,570 forms through rank 46 |
| Kissing number by direct enumeration | 64 forms through rank 28 |

A vector of the stated norm gives an upper bound on the minimum. The default run leaves larger minima, nonisometry, automorphism groups and family counts to separate arguments. Independent integer computations checked the matrices, maps, minima through rank 46 and kissing numbers through rank 28. We independently reproduced the rank-48, rank-64 and rank-72 calculations. A full run in Magma is pending.

For individual checks, load the script once in an interactive Magma session. Loading it also runs the default checks.

```magma
load "verify.m";
G := GramFor("L01-048");
CheckMinimum("L03-046");
CheckShell("L07-022");
IsIsometric(LatticeWithGram(GramFor("L23-006")), LatticeWithGram(GramFor("L23-006-alt")));
```

Direct searches can be prohibitive in high rank. In particular, the rank-72 unimodular lattices each have over six billion shortest vectors.

For each divisor $d>1$ of a squarefree level, the [similarities folder](similarities) contains a matrix $T$ named `ID-d.txt`. The script checks $TGT^{\mathsf T}=dG$, divisibility of $TG$ by $d$, and $|\det T|=d^{n/2}$. The rank of $G$ modulo each prime dividing $d$ is $n/2$. Thus the rows of $T$ span $L\cap dL^*$ by equality of indices. For the rank-28 form at level 6 the script also checks that the ternary discriminant determinant has square class 2.

## Contributions

The idea of using stabilizer codes with $A_2$, $D_4$ and $E_8$ frames originated with the authors. We used ChatGPT (OpenAI) extensively to explore this idea, develop and correct arguments, write and check code, and draft text.

## Citation

Please cite the [announcement](StabilizerLattices.pdf) and include the matrix ID when referring to an individual lattice. See the [citation metadata](CITATION.cff) and [sources and credits](SOURCES.md).
