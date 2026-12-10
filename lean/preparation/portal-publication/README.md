# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Klimov–Sengupta–Biamonte conjecture on the minimum periodic W-state bond dimension

## Original statement

    For every positive integer $n$, is $d(n)=\lfloor n/2\rfloor+1$, where $d(n)$ is the least bond dimension of a translation-invariant matrix product state representation of the normalized $n$-qubit W-state with periodic boundary conditions? This equality requires both attainment at $\lfloor n/2\rfloor+1$ and the lower bound $d\ge\lfloor n/2\rfloor+1$ for every such representation of bond dimension $d$.

## Source or original work

    Petr Klimov, Richik Sengupta and Jacob Biamonte, On Translation-Invariant Matrix Product States and advances in MPS representations of the W-state, arXiv:2306.16456v2 (31 August 2023). DOI 10.48550/arXiv.2306.16456. §3, p. 9, conjecture in the paragraph after the proof of Theorem 1. §4, p. 17, Problem 4, the universal equality $d(n)=\lfloor n/2\rfloor+1$.

## Definitions and assumptions

    A representation of bond dimension $d$ uses the same two complex $d\times d$ matrices $A_0,A_1$ at all sites. For every word $(i_1,\ldots,i_n)\in\{0,1\}^n$, its coefficient in the computational basis is the trace of the matrix product in word order. For the normalized W-state the condition is
    
    $$
    \operatorname{Tr}(A_{i_1}\cdots A_{i_n})=\begin{cases}1/\sqrt{n},&\text{if }\sum_{j=1}^n i_j=1,\\0,&\text{otherwise.}\end{cases}
    $$
