# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bera–Bhattacharya–Chruściński’s Conjecture 2.4 on diagonal-perturbed Tomiyama maps

## Original statement

    Let $d,k\in\mathbb{N}$ with $2\le k\le d$, and let $M_d=M_d(\mathbb{C})$. Write $\Delta(X)$ for the matrix obtained by keeping the diagonal of $X$ and zeroing its off-diagonal entries. For every $\alpha,\beta\in\mathbb{R}$, define $\Phi_{\alpha,\beta}:M_d\to M_d$ by
    
    $$\Phi_{\alpha,\beta}(X)=(1-\alpha-\beta)X+\frac{\alpha}{d}\operatorname{tr}(X)I_d+\beta\Delta(X).$$
    
    Here $I_d$ is the identity matrix, and $\operatorname{tr}$ is the ordinary trace. A map is $k$-positive if $\mathrm{id}_{M_k}\otimes\Phi_{\alpha,\beta}$ carries every positive semidefinite matrix in $M_k(\mathbb{C})\otimes M_d$ to a positive semidefinite matrix. Is $\Phi_{\alpha,\beta}$ $k$-positive if and only if $(\alpha,\beta)$ lies in the following convex hull in $\mathbb{R}^2$?
    
    $$\operatorname{conv}\left\{(0,0),\ \left(0,\frac{d}{d-1}\right),\ \left(\frac{d}{d-1},-\frac{1}{d-1}\right),\ \left(\frac{kd}{kd-1},0\right)\right\}.$$
    
    At $k=d$ the hull is a triangle. At $k=1$ the paper gives a different positive region in Corollary 2.3.

## Source or original work

    Anindita Bera, Bihalan Bhattacharya and Dariusz Chruściński, Tomiyama-type maps with a diagonal perturbation, arXiv:2604.18600v1 (9 April 2026), DOI 10.48550/arXiv.2604.18600. §2.2, Conjecture 2.4, printed and PDF p. 4. The first three vertices are defined on p. 4, the map and the fourth vertex by Eq. (6) on p. 2 and Eq. (2) on p. 1, respectively. The amplification is explicit in the proof of Proposition 2.5 on p. 5.

## Definitions and assumptions

    $d,k\in\mathbb{N}$ satisfy $2\le k\le d$. $\alpha,\beta\in\mathbb{R}$. The diagonal is taken in the standard basis of $\mathbb{C}^d$.
