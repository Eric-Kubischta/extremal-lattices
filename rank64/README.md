# Rank 64 · 115-bit generator

Start Magma in this directory with assertions enabled. [Gram64.m](Gram64.m) is self-contained. It returns an integral Gram matrix in row coordinates.

```magma
load "Gram64.m";
G := Gram64Index(2026);
H := Gram64Index(2^115 - 1);
bits := &cat["0" : j in [1..115]];
assert Gram64(bits) eq Gram64Index(0);
```

Use `Gram64Index(n)` for integers from zero to $2^{115}-1$ or `Gram64(bits)` for a string of exactly 115 binary digits. The first character is the most significant bit. Leading zeros count.

## One check for all inputs

Run `magma Parity64.m` in this directory. It loads `Gram64.m`. The largest step stores 816,000 integer rows of length 64. Allow time and memory for a full enumeration.

Halve basis vectors 17 through 32 of the zero input. In this common larger lattice every output vector has coordinates

$$
(a,\ aU+2b,\ c)
$$

for integral blocks of lengths 16, 16 and 32. Here $U$ is the symmetric matrix filled by the input bits. **If the first block is even, the middle block must be even.** This holds for every input.

The script doubles squared lengths to work with an integral Gram matrix. Up to sign it finds 960 vectors of scaled norm four and 815,040 of scaled norm eight, with no others through eight. Every one has even first block and an odd entry in the middle block. Thus every output avoids squared lengths two and four.

The shear has determinant one. The checked block congruences reduce evenness to $aUa^{t}=0$ modulo two, since $U$ is symmetric with zero diagonal. A norm-six witness for the zero input has even first block and therefore belongs to every output. This gives minimum six throughout. The argument that distinct strings give nonisometric lattices is reserved for the full paper.
