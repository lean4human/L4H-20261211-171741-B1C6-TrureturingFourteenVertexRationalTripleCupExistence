# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Existence of a fourteen-vertex simplicial complex with a nonzero rational triple cup product

## Original statement

    Does there exist a finite abstract simplicial complex \(K\) with exactly fourteen vertices and classes \(a,b,c\in H^1(K;\mathbb{Q})\) such that \(a\smile b\smile c\ne 0\) in \(H^3(K;\mathbb{Q})\)?

## Source or original work

    Trureturing Requests #1120, issue comment 7625404806, first paragraph of “Minimum degree twelve for fourteen-vertex rational triple detectors.”

## Definitions and assumptions

    Use ordinary simplicial cohomology with rational coefficients. The dimension and homeomorphism type of \(K\) are unrestricted. Equivalently, some rational simplicial \(3\)-cycle has nonzero pairing with the triple product. The Lean target labels all fourteen vertices by \(\mathrm{Fin}\,14\). It uses three degree-one cocycles whose Alexander–Whitney product is outside the image of the degree-two coboundary.
