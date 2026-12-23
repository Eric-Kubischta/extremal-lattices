# Sources and credits

[Announcement](StabilizerLattices.pdf) · [Catalogue](catalogue.csv) · [README](README.md)

Eric Kubischta and Ian Teixeira, *Extremal lattices from quantum stabilizer codes*, research announcement and data, 23 December 2026.

## Reference data

* **Rank 48.** The four comparison forms are integral changes of basis of the reference matrices in the [Nebe–Sloane Catalogue of Lattices](https://www.math.rwth-aachen.de/~Gabriele.Nebe/LATTICES/). See G. Nebe, [A fourth extremal even unimodular lattice of dimension 48](https://doi.org/10.1016/j.disc.2014.05.011). The comparison uses [Remark 3.3 in the revised manuscript](https://www.math.rwth-aachen.de/~Gabriele.Nebe/papers/aut5.pdf).
* **Rank 72.** [L01-072-N](grams/072/L01-072-N.txt) recovers the example of G. Nebe, [An even unimodular 72-dimensional lattice of minimum 8](https://www.math.rwth-aachen.de/~Gabriele.Nebe/papers/Ext72.pdf). The identification uses G. Nebe and R. Parker, [On extremal even unimodular 72-dimensional lattices](https://www.math.rwth-aachen.de/~Gabriele.Nebe/papers/goodneu.pdf), Definition 1.1 and Theorem 1.4. For the full group of this example we use G. Nebe, [On automorphisms of extremal even unimodular lattices of dimension 48](https://arxiv.org/pdf/1212.0865), §6, Theorem 6.2.
* **Rank 80.** For comparison see C. Bachoc and G. Nebe, [Extremal lattices of minimum 8 related to the Mathieu group M22](https://doi.org/10.1515/crll.1998.004).
* **Rank 88.** [U88-a](grams/088/U88-a.txt) and [U88-b](grams/088/U88-b.txt) recover the examples of R. Sakamoto, [Two extremal even unimodular lattices of rank 88](https://arxiv.org/abs/2609.15633). See the catalogue entries [ideal115L0](https://www.math.rwth-aachen.de/~Gabriele.Nebe/LATTICES/dim88a.html) and [ideal115L](https://www.math.rwth-aachen.de/homes/Gabriele.Nebe/LATTICES/dim88b.html).
* **Rank 112.** roiban1344, [An extremal even unimodular lattice in dimension 112](https://github.com/roiban1344/112-dimensional-extremal-even-unimodular-lattice), computational draft, Theorem A and data. [L01-112](grams/112/L01-112.txt) reproduces the numerical entries of `L112_gram_LLL.txt` with the heading and formatting normalized. This source data is distributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). We rely on the source for minimum ten and claim no additional class in this rank.

## Comparisons

* The largest even rank-64 estimate uses O. King, [A mass formula for unimodular lattices with no roots](https://arxiv.org/abs/math/0012231), Table 1.
* For the odd rank-64 comparison we use the six lattices of M. Harada, [arXiv:2612.36750v1](https://arxiv.org/abs/2612.36750v1). Five of our examples have a kissing number in his list. These five comparisons remain undecided by kissing number alone.
* For type 6a see I. Teixeira, [arXiv:2609.27148](https://arxiv.org/abs/2609.27148). The rank-28 form in this release has type 6b. For wider context see [The known extremal strongly modular lattices](https://www.math.rwth-aachen.de/homes/Gabriele.Nebe/LATTICES/ExtLat.html).

Third-party data retain their original terms. Please credit the original sources for recovered examples. 

## Contributions

The idea of using stabilizer codes with $A_2$, $D_4$ and $E_8$ frames originated with the authors. We used ChatGPT (OpenAI) extensively to explore this idea, develop and correct arguments, write and check code, and draft text.
