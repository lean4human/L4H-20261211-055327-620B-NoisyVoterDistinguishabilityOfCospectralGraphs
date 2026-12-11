# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can the noisy voter model distinguish cospectral graphs?

## Original statement

    Let $(G_1,u_1)$ and $(G_2,u_2)$ be non-isomorphic finite connected rooted simple graphs, each with at least one edge. Neither underlying graph is a star. Assume their simple random walk transition matrices have the same eigenvalues, counted with algebraic multiplicity.
    
    For every common noise parameter $\varepsilon\in(0,1)$, can the two graphs be distinguished from the sequences of discrete-time noisy voter opinions at $u_1$ and $u_2$? Equivalently, for the laws $\mathbb P_1$ and $\mathbb P_2$ on the two graphs, does there exist a sequence of sets $A_t\subseteq\{0,1\}^t$ such that
    $$
    \lim_{t\to\infty}\mathbb P_1\bigl((X^{(1)}_s(u_1))_{s=1}^t\in A_t\bigr)=1,\qquad
    \lim_{t\to\infty}\mathbb P_2\bigl((X^{(2)}_s(u_2))_{s=1}^t\in A_t\bigr)=0?
    $$

## Source or original work

    Itai Benjamini, Hagai Helman Tov and Maksim Zhukovskii, Global information from local observations of the noisy voter model on a graph, Annals of Probability, volume 51, issue 5, pages 1963–1992, 2023. Final question of the third subsection of Section Seven on page thirty-four of the second arXiv version.

## Definitions and assumptions

    A rooted isomorphism is a graph isomorphism taking $u_1$ to $u_2$. A star is a complete bipartite graph $K_{1,k}$ with $k\ge 1$. For $j\in\{1,2\}$, the transition matrix of the simple random walk on $G_j$ is given by
    $$
    P_j(x,y)=\frac{\mathbf{1}\{x\sim_{G_j}y\}}{\deg_{G_j}(x)}.
    $$
    The degree denominators are positive by connectivity and the presence of an edge. Equality of the eigenvalues with their multiplicities is equality of the characteristic polynomials of $P_1$ and $P_2$.
    
    At time zero the opinions $X^{(j)}_0(x)$ are independent fair bits. At each positive integer time, all vertices update simultaneously. Each vertex independently refreshes to a new fair bit with probability $\varepsilon$. With probability $1-\varepsilon$, it chooses a uniformly random neighbor and copies that neighbor's opinion from the preceding time. The initial bits, refresh decisions, fresh bits and neighbor choices are mutually independent across their indices. The decision set $A_t$ can depend on the graph pair, the roots and the common noise parameter. The test uses only the first $t$ positive-time opinions at the observed root.
