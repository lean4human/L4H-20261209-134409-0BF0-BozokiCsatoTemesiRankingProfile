# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bozóki–Csató–Temesi Problem 5 on the realization of complete ranking profiles

## Original statement

    Let \(v=(v_{XYZ},v_{XZY},v_{YXZ},v_{YZX},v_{ZXY},v_{ZYX})\) be a vector of nonnegative real numbers with sum one. For a permutation \(ABC\) of the roles \(X,Y,Z\), the coordinate \(v_{ABC}\) refers to the strictly decreasing order \(A>B>C\).
    
    When do there exist mutually independent real-valued random variables \(X,Y,Z\) on a common probability space with \(\Pr(A>B>C)=v_{ABC}\) for all six orders? Is this equivalent to the following finite criterion?
    
    There are three weight functions \(p_X,p_Y,p_Z\) on \(\{1,\ldots,15\}\), each nonnegative, of total mass one, and positive at at most five labels, such that for every order \(ABC\),
    \[
    v_{ABC}=\sum_{1\le k<j<i\le15}p_A(i)p_B(j)p_C(k).
    \]

## Source or original work

    Sándor Bozóki, László Csató and József Temesi, Condorcet’s nontransitive dice: A minimal realization of a complete ranking profile, arXiv:2611.23308v1 (2026). §5, Problem 5 and Equation (7), printed p. 6.

## Definitions and assumptions

    The simplex includes vectors with zero coordinates. The six strict orders are disjoint, so their probabilities summing to one makes the three variables pairwise distinct almost surely. The variables may have arbitrary real laws. The finite criterion counts distinct labels of positive mass, with arbitrary real weights.
