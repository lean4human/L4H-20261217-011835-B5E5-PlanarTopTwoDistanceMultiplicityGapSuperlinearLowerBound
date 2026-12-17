# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Clemen–Dumitrescu–Liu’s superlinear lower-bound question on the top two planar distance multiplicities

## Original statement

    For a finite set $A\subseteq\mathbb R^2$, let $D(A)$ be the set of distances between distinct points of $A$. For $d\in D(A)$, let $f_A(d)$ count the unordered pairs at distance $d$. List the distinct distance values as $d_1,\ldots,d_k$ in nonincreasing order of $f_A(d_i)$. Two distinct distances may tie in multiplicity and still occupy separate ranks. In particular, a tie for first gives $f_A(d_1)-f_A(d_2)=0$.
    
    Let $M(n)$ be the maximum of $f_A(d_1)-f_A(d_2)$ over the eligible sets of $n$ points. Is there a constant $c>0$ such that for every sufficiently large integer $n$,
    $$M(n)\ge n^{1+c/\log\log n}\,?$$

## Source or original work

    Felix Christian Clemen, Adrian Dumitrescu, and Dingyuan Liu, On Multiplicities of Interpoint Distances, arXiv:2505.04283v5 (2026), §1.3, Problem 1.11, p. 3. This is the lower-bound question associated with Erdős Problem 959.

## Definitions and assumptions

    Use ordinary Euclidean distance and natural logarithms. A set is eligible if it determines at least two distinct distance values. Sets with zero or one distance have no second rank and are omitted. Set $M(n)=0$ when there are no eligible sets of size $n$. The inequality concerns only sufficiently large $n$.
