# Upper Bound for Tao's Optimization Constant 6a

Machine-checked Lean 4 + Mathlib formalization of `Constant6a.c6a_upper_bound` ($C_{6a} \le 1/2$), by **Samuel Bevins** and **Yunus Bidav**, prepared for the Palomar registry (submission form: https://submit.palomar-registry.org/) and `google-deepmind/formal-conjectures`.

## Mathematical Statement & Proof Idea

Tao's Optimization Constant 6a [Tao6a] is the supremum of all real constants $c \in \mathbb{R}$ such that every finite union-closed family $A \neq \lbrace \emptyset \rbrace$ of finite subsets of $\mathbb{N}$ contains an element $i \in \mathbb{N}$ belonging to at least a $c$-fraction of the sets in $A$:

$$
C_{6a} := \sup \Bigl\lbrace c \in \mathbb{R} \;\Bigm|\; \forall A : \mathrm{Finset}(\mathrm{Finset}\,\mathbb{N}),\; A \neq \lbrace \emptyset \rbrace \to (\forall X \in A,\; \forall Y \in A,\; X \cup Y \in A) \to \exists i \in \mathbb{N},\; c \cdot \lvert A \rvert \le \lvert \lbrace x \in A \mid i \in x \rbrace \rvert \Bigr\rbrace.
$$

Frankl's union-closed sets conjecture (posed in 1979; see [F1995, BS2015]) asserts that $C_{6a} = 1/2$. That $1/2$ cannot be exceeded is the classical Boolean power-set sharpness observation recorded alongside the conjecture [F1995, BS2015, Tao6a]: in the power set $\mathcal{P}(U)$ of any non-empty finite ground set $U$, every element $i \in U$ belongs to exactly half of the $2^{\lvert U \rvert}$ subsets.

**`Constant6a.c6a_upper_bound`** proves $C_{6a} \le 1/2$ via `csSup_le` using nonemptiness witness $c = 0$ and the minimal $1$-element power-set witness $U = \lbrace 0 \rbrace$, namely the two-set union-closed family

$$
A = \mathcal{P}(\lbrace 0 \rbrace) = \bigl\lbrace \emptyset,\, \lbrace 0 \rbrace \bigr\rbrace,
$$

for which $A \neq \lbrace \emptyset \rbrace$, $\lvert A \rvert = 2$, and $\lvert \lbrace x \in A \mid i \in x \rbrace \rvert \le 1$ for every $i \in \mathbb{N}$ (attaining $1$ at $i = 0$ and $0$ for $i \neq 0$), yielding $2c \le 1$ and hence $c \le 1/2$.

## Upstream Fidelity (`google-deepmind/formal-conjectures`)

The definition `Constant6a.C6a` and theorem statement `Constant6a.c6a_upper_bound` in `Challenge.lean` and `Constant6aUpperBound/Basic.lean` are copied verbatim from `FormalConjectures/OptimizationConstants/6a.lean` (`08428abdc29fc34c0175bb67431db3b3d0406801`) [FC2026], omitting only `FormalConjecturesUtil` benchmark attributes (`@[optimization_constant]`, `@[category]`) so `Challenge.lean` imports solely Mathlib.

## Repository Map

- `Challenge.lean`: statement surface (`sorry`) audited by readers and `lake comparator`.
- `Constant6aUpperBound/Basic.lean`: kernel-verified proof of `Constant6a.c6a_upper_bound` (`[propext, Classical.choice, Quot.sound]` only, `0` `sorry`, `0` `native_decide`).
- `Solution.lean`: re-exports `Constant6aUpperBound` for `lake comparator`.
- `comparator.json`: `lake comparator` target declaration and axiom whitelist configuration.
- `formalization.yaml`: Palomar `v0.4` provenance, authorship, automation, and review metadata.

## References

- **[F1995]** Péter Frankl, *Extremal set systems*, in R. L. Graham, M. Grötschel, and L. Lovász (eds.), *Handbook of Combinatorics*, Vol. 2, Elsevier, Amsterdam, 1995, pp. 1293–1329.
- **[BS2015]** Henning Bruhn and Oliver Schaudt, *The Journey of the Union-Closed Sets Conjecture*, *Graphs and Combinatorics* **31**(6) (2015), 2043–2074 ([arXiv:1309.3297](https://arxiv.org/abs/1309.3297)).
- **[Tao6a]** Terence Tao (ed.), *Optimization Problem 6a: Union-closed sets constant*, https://teorth.github.io/optimizationproblems/constants/6a.html.
- **[FC2026]** The Formal Conjectures Authors, `FormalConjectures/OptimizationConstants/6a.lean`, https://github.com/google-deepmind/formal-conjectures (`08428abdc29fc34c0175bb67431db3b3d0406801`).

## Provenance & License

Formalized by Samuel Bevins and Yunus Bidav with assistance from a local swarm, and verified line-by-line against `google-deepmind/formal-conjectures`.

Apache License 2.0 (`LICENSE`), matching `google-deepmind/formal-conjectures`.
