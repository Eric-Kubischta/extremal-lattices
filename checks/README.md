# Verification of seven even unimodular Gram matrices

Eric Kubischta and Ian Teixeira · Research announcement

Run Magma in the `checks/` directory with assertions enabled. Each command is independent. The mathematical checks were tested using separate integer computations. A full run in Magma is pending.

| Command | What it checks |
| --- | --- |
| `magma basic.m` | Rank, integrality, positive definiteness, parity, determinant and a diagonal norm witness for all seven matrices |
| `magma rank48.m` | Direct exclusion of vectors of norm two and four in the fifth lattice |
| `magma distinguish48.m` | The rank-48 minimum and the finite tests for the comparison argument below |
| `magma rank72.m` | The six minima by one rank-24 enumeration and finite binary tests |
| `magma distinguish72.m` | The six minima, small symmetry groups, bounds on the normalizers and identification of the Nebe representative |

To use the seven matrices alone, load `Grams.m`. It defines `G48`, `G72A`, `G72C`, `G72D`, `G72G`, `G72B` and `G72N` in the bases used in the catalogue. The last is the recovery of Nebe’s lattice. Matrix data are embedded directly.

The rank-72 test uses a decomposition into three rank-24 components to prove minimum eight for each supplied matrix. The [comparison script](distinguish72.m) supplies the finite checks for the argument below. Both ranks use published results in the comparison.

The full paper will give proofs of the announced rank-48 normalizer order, the full automorphism group orders of the five new rank-72 lattices and the $A_5$ classification. It will also exhibit the common stabilizer code in rank 72.

## Rank 48

[distinguish48.m](distinguish48.m) checks the new Gram matrix $G$, its minimum and an integral isometry $R$ of order 15. The fixed space of $R^3$ has dimension eight. By the group and automorphism-type tables of [Nebe](https://doi.org/10.1016/j.disc.2014.05.011), neither $P_{48p}$ nor $P_{48q}$ has group order divisible by five. On $P_{48n}$ a Sylow 5-subgroup has order five and acts without fixed vectors. This excludes all three.

To treat $P_{48m}$ put

$$
C=9G+\sum_{j=1}^6 b_j\big(R^jG+G(R^j)^{\mathsf T}\big),
\qquad b=(3,1,1,0,2,1).
$$

The script finds 60 lines through $C$-norm 22. The supplied representatives generate 120 distinct signed vectors of $C$-norm 22 and $G$-norm six in four regular orbits of $\langle -I,R\rangle$. Their span has rank 40. For every two different representatives $u,v$, the sequence $\langle u,vR^k\rangle_G$ has no period three.

By [Remark 3.3 in Nebe’s revised manuscript](https://www.math.rwth-aachen.de/~Gabriele.Nebe/papers/aut5.pdf) the group of $P_{48m}$ has an abelian normal subgroup $C_5^2\times C_3$ of index 16. If our lattice were isometric to it, the odd-order element $R$ would belong to that subgroup. Thus some $E\cong C_5^2$ would centralize $R$ and preserve $C$. A 5-group fixes each of the four orbits setwise. An element of $E$ acts on each regular orbit by a power of $R^3$. The cross-pairing test forces the powers on all four orbits to agree. A nonidentity element of the kernel of this action would fix the rank-40 span pointwise.

Its moving lattice $M$ has rank $k=4$ or 8. Primitivity and unimodularity identify the orthogonal projection onto the moving space with $M^*$. Thus $(1-g)M^*\subset M$ and $\det M\le 5^{k/4}$. In either rank the ball of radius $\sqrt6$ has volume greater than $2^k5^{k/8}$. Minkowski's convex body theorem, with a slightly smaller radius, contradicts minimum six.

## Rank 72

[rank72.m](rank72.m) uses a geometric certificate for each finished Gram matrix. It does not need the quantum input. Let $W$ be [the rank-24 form](geometry72.m). The script verifies evenness, unimodularity and minimum four, then enumerates its 98,280 shortest lines. For each $G$ we give an integral matrix $P$ with

$$
P\operatorname{diag}(W,W,W)P^{\mathsf T}=2G.
$$

The coordinates of this decomposition are local to each certificate.

For a lattice vector $x$, write the three blocks of $xP$ as $u_i$. Their norms sum to twice the $G$-norm, hence to a multiple of four. Invertible changes of binary coordinates in the three blocks give labels $(a_i,b_i)$ with $a_1=a_2=a_3$ and $b_1+b_2+b_3=0$. These identities are checked on a basis. The following exhausts the possibilities for a nonzero vector.

1. A nonzero block with zero label has all coordinates even and norm at least 16.
2. One nonzero label is impossible. With exactly two nonzero labels, both first halves vanish. The corresponding binary subspaces are totally singular for the norm divided by two modulo two. Their representatives have norms divisible by four. No norm-four vector has first half zero. Thus each of the two blocks contributes at least eight.
3. With three nonzero labels, a sum below 16 divisible by four can only be $4+4+4$. For each nonzero first half the script collects 24 possible second halves from shortest lines in each block. It checks that no sum from the first two sets occurs in the third.

Thus $\mu(G)\ge8$. A diagonal entry gives equality. This check proves the six minima independently of the statement that a single code gives all six.

### Comparing the six classes

Run `magma distinguish72.m`. It loads [rank72.m](rank72.m) and [witness72.m](witness72.m). The goal is to distinguish the lattices by their groups of symmetries of 2-power order. One must allow isometries that mix the three blocks.

| Form | Graph vertices | Graph group order | Subgroup order | Involutions in subgroup |
| --- | ---: | ---: | ---: | ---: |
| A | 90 | 90 | 16 | 7 |
| C | 36 | 36 | 32 | 7 |
| D | 144 | 576 | 512 | 15 |
| G | 480 | 1,440 | 256 | 31 |
| B | — | — | 512 | 39 |

**What the graphs measure.** The label equations describe the entire binary image since both spaces have dimension 36. The determinant identity gives index $2^{36}$, so the rows of $P$ generate the full preimage. For each first half $a$, take the three sets of second halves from shortest lines. Form their sets of nonzero differences. Score $a$ by adding the sizes of the three pairwise intersections of these difference sets. Select the labels of one score as vertices. Join two when the score of their sum is divisible by the specified modulus. The four choices in `graphs72` give spanning vertex sets.

**Why this bounds the block symmetries.** Each lattice isometry permuting the blocks induces Leech isometries on their projections. It acts on labels by $(a,b_i)\mapsto(aM,b_iR+aD_i)$. Indeed $a=0$ is detected by allowing another block to vanish. The label equations force common maps $M,R$, the latter by taking equal second halves in two blocks. Differences cancel the translations, so scores and adjacency are preserved.

The kernel consists of the eight independent choices of block signs. The vertices span, so $M=I$. The three lists of difference-set sizes are distinct, so each block is fixed. Duality between the totally singular half and its quotient then forces $R=I$. In each block more than 2,047 nonzero labels admit no translation period, so they span and $D_i=0$. Trivial action modulo two fixes each shortest line by the parallelogram identity. The norm-four basis has connected nonorthogonality graph, forcing a common sign in each block. Hence the block stabilizer order divides eight times the graph group order.

**Why the test covers arbitrary isometries.** For each of A, C, D and G, Magma closes the supplied generators and block signs to a group $P$. Its order is the largest power of two dividing eight times the graph group order. Inside $P$ the three signs are uniquely characterized among triples of trace-24 involutions summing to the identity by how many are central. Thus every isometry normalizing $P$ permutes the signs and their negative eigenspaces, the blocks. If $P$ were properly contained in a larger 2-group, its normalizer there would be larger by the normalizer condition for finite 2-groups. The graph bound forbids this. Hence the four different orders are Sylow orders.

**The remaining two forms.** B has a subgroup of order 512, leaving only D among the first four. In D this would be Sylow, but 39 involutions disagree with 15. For N the second projection verifies that the three blocks are congruent modulo one totally singular 12-space and sum into a complementary totally singular 12-space. This identifies N by [Nebe–Parker, Theorem 1.4](https://www.math.rwth-aachen.de/~Gabriele.Nebe/papers/goodneu.pdf). [Nebe, Theorem 6.2](https://arxiv.org/pdf/1212.0865) gives a Sylow order of 256, leaving only G. The group of G contains an elementary abelian subgroup of order 32. The group of N is $(\mathrm{SL}_2(25)\times\mathrm{PSL}_2(7)):2$, of elementary abelian 2-rank at most $1+2+1=4$ since the first factor has a unique involution and the second has dihedral Sylow 2-subgroups.
