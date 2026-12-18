# Reducing the exceptional order with an elementary 2-subgroup

Consider a family of size n with unique multiset sums in a group of order 23·2^(n−5). Suppose the group surjects onto a group of order 23 with kernel killed by two. Lean proves that if n ≥ 5, such an example yields another of the same form with family size between 5 and 23, inclusive.

When n > 23, two entries have the same image in the group of order 23. Unique multiset sums make the entries distinct, so their difference is a nonzero element of order two. Relabeling puts those entries first and second. Genkin's quotient lemma deletes the first entry and quotients by that difference while preserving unique multiset sums. The group order halves, the map onto the order-23 group descends, and its new kernel is still killed by two. Iteration gives the bound on family size.

This reduction addresses the exceptional order in the cited discussion when the Sylow 2-subgroup is elementary abelian. Genkin reports the gap bound through size seven, which leaves sizes 8 through 23 for this case. The general gap conjecture remains open. [Exceptional-order reduction](https://github.com/lean4human/L4H-20261218-023836-3552-OrderGapForUniqueMultisetSumsInFiniteAbelianGroups/issues/3) · [Genkin, Lemma 9 and Conjecture 23](https://arxiv.org/html/2612.19109v1#S9)

With the topic's dependencies built, run from the repository root.

~~~sh
topic_root="$PWD"
proof_dir="$topic_root/research/elementary-kernel-ums"
cd "$topic_root/lean/environment"
lake env sh -c 'export LEAN_PATH="$1:$LEAN_PATH"
  cd "$1"
  lean --trust=0 -o DyadicCollisions.olean DyadicCollisions.lean &&
  lean --trust=0 -o InvolutionQuotient.olean InvolutionQuotient.lean &&
  lean --trust=0 ElementaryKernelReduction.lean' sh "$proof_dir"
~~~

Lean 4.35.0 reports propext, Classical.choice and Quot.sound. Original contributions are licensed CC BY 4.0.
