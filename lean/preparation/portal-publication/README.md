# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Faifman–Polterovich Question 4.2 on the first Dirichlet p-Laplacian eigenvalue of an intersection

## Original statement

    For every integer $n\ge 1$, every real $p$ with $1<p<\infty$ and $p\ne 2$, and every pair of convex bodies $K,L\subseteq\mathbb{R}^n$ that are centrally symmetric about a common point, does the following inequality hold?
    
    $$
    \lambda_{1,p}(K\cap L)\le \lambda_{1,p}(K)+\lambda_{1,p}(L).
    $$
    
    For a convex body $A$, let $U=\operatorname{int}(A)$. The first Dirichlet eigenvalue $\lambda_{1,p}(A)$ of the Euclidean $p$-Laplacian is given by the Rayleigh quotient
    
    $$
    \lambda_{1,p}(A)
    =\inf_{0\ne u\in W^{1,p}_0(U)}
    \frac{\displaystyle\int_U |\nabla u|_2^p\,dx}{\displaystyle\int_U |u|^p\,dx}.
    $$

## Source or original work

    Dmitry Faifman and Iosif Polterovich, The Faber–Krahn position of convex bodies and Gaussian measure inequalities, arXiv:2607.21539v2 (5 August 2026), DOI 10.48550/arXiv.2607.21539. Section 4.2, The p-Laplacian, Question 4.2, first question, printed and PDF page 36. The variational definition is in Section 2.6, page 12.

## Definitions and assumptions

    A convex body is a compact convex set with nonempty interior. Translate both bodies by the same vector so their common center is the origin, giving $K=-K$ and $L=-L$. Each interior contains an open ball about the origin, so $K\cap L$ is also a convex body with $\operatorname{int}(K\cap L)=\operatorname{int}(K)\cap\operatorname{int}(L)$. The test functions are real-valued, the integrals use Lebesgue measure, and $|\nabla u|_2$ is the Euclidean length of the weak gradient. The space $W_0^{1,p}(U)$ is the closure of $C_c^\infty(U)$ in the Sobolev norm.
