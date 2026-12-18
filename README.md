# Upper Bound for Tao's Optimization Constant 6a ($C_{6a} \le 1/2$)

Machine-checked Lean 4 + Mathlib formalization of `Constant6a.c6a_upper_bound`, by **Samuel Bevins** and **Yunus Bidav**, prepared for the Palomar registry (submission form: https://submit.palomar-registry.org/) and `google-deepmind/formal-conjectures`.

## Mathematical Statement

Tao's Optimization Constant 6a is the largest real constant $c$ such that every union-closed family $A \neq \{\emptyset\}$ of finite subsets of $\mathbb{N}$ contains an element $i \in \mathbb{N}$ belonging to at least a $c$-fraction of the sets in $A$:

$$C_{6a} := \sup \Big\{ c \in \mathbb{R} \;\Big|\; \forall A : \mathrm{Finset}(\mathrm{Finset}\,\mathbb{N}),\; A \neq \{\emptyset\} \to (\forall X \in A, \forall Y \in A, X \cup Y \in A) \to \exists i \in \mathbb{N},\; c \cdot |A| \le |\{x \in A \mid i \in x\}| \Big\}.$$

- **`Constant6a.c6a_upper_bound`**: $C_{6a} \le 1/2$ (Frankl, 1995), proved via the two-set union-closed power set $A = \{\emptyset, \{0\}\}$ where $|A| = 2$ and $|\{x \in A \mid i \in x\}| \le 1$ for all $i \in \mathbb{N}$.

## Upstream Fidelity (`google-deepmind/formal-conjectures`)

The definition `Constant6a.C6a` and theorem statement `Constant6a.c6a_upper_bound` in `Challenge.lean` and `Constant6aUpperBound/Basic.lean` are copied verbatim from `FormalConjectures/OptimizationConstants/6a.lean` (`08428abdc29fc34c0175bb67431db3b3d0406801`), omitting only `FormalConjecturesUtil` benchmark attributes (`@[optimization_constant]`, `@[category]`) so `Challenge.lean` imports solely Mathlib.

## Repository Map

- `Challenge.lean`: statement surface (`sorry`) audited by readers and `lake comparator`.
- `Constant6aUpperBound/Basic.lean`: kernel-verified proof of `Constant6a.c6a_upper_bound` (`[propext, Classical.choice, Quot.sound]` only, `0` `sorry`, `0` `native_decide`).
- `Solution.lean`: re-exports `Constant6aUpperBound` for `lake comparator`.
- `comparator.json`: `lake comparator` target declaration and axiom whitelist configuration.
- `formalization.yaml`: Palomar `v0.4` provenance, authorship, automation, and review metadata.

## Provenance & License

Formalized by Samuel Bevins and Yunus Bidav with assistance from a local swarm, and verified line-by-line against `google-deepmind/formal-conjectures`.

Apache License 2.0 (`LICENSE`), matching `google-deepmind/formal-conjectures`.
