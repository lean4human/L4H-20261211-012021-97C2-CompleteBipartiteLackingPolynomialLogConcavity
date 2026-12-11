# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alofi–Dukes conjecture on log-concavity of complete bipartite lacking polynomials

## Original statement

    Let $m,n\ge 2$ be integers. Let $G=K_{m,n}$ have bipartition $A\sqcup B$ with $|A|=m$ and $|B|=n$, and fix a sink $s\in A$. Write $V$ for its vertex set and $d(v)$ for the degree of vertex $v$.
    
    A stable configuration is an assignment $c$ of nonnegative integers to the non-sink vertices such that $0\le c(v)<d(v)$ for every $v\in V\setminus\{s\}$. Such a configuration is stochastically recurrent if there exists an orientation $O$ of all edges of $G$ satisfying
    $$\operatorname{in}_O(v)\ge d(v)-c(v)\qquad\text{for every }v\in V\setminus\{s\},$$
    where $\operatorname{in}_O(v)$ is the number of edges oriented into $v$. Let $\operatorname{Sto}(G)$ denote the set of stochastically recurrent configurations.
    
    Define the total lacking number and the lacking polynomial by
    $$\ell(c)=\sum_{v\in V\setminus\{s\}}(d(v)-c(v)-1),\qquad L_{m,n}(x)=\sum_{c\in\operatorname{Sto}(G)}x^{\ell(c)}.$$
    For each nonnegative integer $k$, write $a_k=[x^k]L_{m,n}(x)$, and let $D=\deg L_{m,n}$.
    
    Conjecture 13(i) asserts that for every pair of integers $m,n\ge 2$, the coefficient sequence of $L_{m,n}(x)$ is log-concave. Prove that for every integer $k$ with $0<k<D$,
    $$a_k^2\ge a_{k-1}a_{k+1}.$$

## Source or original work

    Amal Alofi and Mark Dukes, A note on the lacking polynomial of the complete bipartite graph, arXiv:2411.02667v1 (4 November 2024), page 9, Conjecture 13(i). Definition 1, Theorem 2, Definition 3 and Proposition 4 appear on pages 2–3. DOI 10.1016/j.disc.2024.114323.

## Definitions and assumptions

    The sink lies in the first part, of size $m$. The degrees in the first and second parts are $n$ and $m$, respectively. By Proposition 4 of the source, the compatibility condition is equivalently $\operatorname{out}_O(v)\le c(v)$ at every non-sink vertex. Each recurrent configuration contributes once to the polynomial.
    
    Coefficients at indices greater than $D$ are zero. Thus the same inequality may equivalently be required for all positive integers $k$, since $a_{k+1}=0$ when $k\ge D$. The source proves the special cases $m=2$ or $n=2$ in Theorem 12. The conjecture covers the entire range $m,n\ge 2$.
