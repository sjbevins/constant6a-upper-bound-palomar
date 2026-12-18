# Upper Bound for Tao's Optimization Constant 6a

Machine-checked Lean 4 and Mathlib formalization of `Constant6a.c6a_upper_bound` ($C_{6a} \le \frac{1}{2}$), matching [`FormalConjectures/OptimizationConstants/6a.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/OptimizationConstants/6a.lean) in [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures).

## Mathematical Statement & Proof

Let $\mathcal{U}$ denote the collection of all finite families $A \neq \lbrace \emptyset \rbrace$ of finite subsets of $\mathbb{N}$ that are closed under binary unions ($X, Y \in A \implies X \cup Y \in A$). Tao's Optimization Constant 6a [[Tao6a]](#references) is the supremum of all real constants $c$ such that every $A \in \mathcal{U}$ contains an element $i \in \mathbb{N}$ belonging to at least a $c$-fraction of the sets in $A$:

```math
C_{6a} = \sup \left\{ c \in \mathbb{R} \;\middle|\; \forall A \in \mathcal{U},\ \exists i \in \mathbb{N},\ c\,|A| \le |\{x \in A : i \in x\}| \right\}.
```

In `Challenge.lean` (copied verbatim from [`FormalConjectures/OptimizationConstants/6a.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/OptimizationConstants/6a.lean) [[FC2026]](#references)), the constant and target upper bound are stated as:

```lean
noncomputable def C6a : ℝ :=
  sSup {c : ℝ | ∀ (A : Finset (Finset ℕ)), A ≠ {∅} →
    (∀ᵉ (X ∈ A) (Y ∈ A), X ∪ Y ∈ A) → ∃ i, c * #A ≤ #{x ∈ A | i ∈ x}}

theorem c6a_upper_bound : C6a ≤ 1 / 2 := by
  sorry
```

### Literature Origin & Proof Construction

Frankl's union-closed sets conjecture (posed by Péter Frankl in 1979; see [[F1995]](#references) and [[BS2015]](#references)) conjectures that $C_{6a} = \frac{1}{2}$. That the constant $\frac{1}{2}$ cannot be exceeded is the classical Boolean power-set sharpness observation noted alongside the conjecture [[F1995]](#references), [[BS2015]](#references), [[Tao6a]](#references): for any non-empty finite ground set $U$, the power set $\mathcal{P}(U)$ of all $2^{|U|}$ subsets of $U$ is closed under unions and satisfies $\mathcal{P}(U) \neq \lbrace \emptyset \rbrace$, while every element $i \in U$ belongs to $2^{|U|-1} = \frac{1}{2}{|\mathcal{P}(U)|}$ subsets (and every $i \notin U$ belongs to $0$ subsets).

In `Constant6aUpperBound/Basic.lean`, `Constant6a.c6a_upper_bound` establishes $C_{6a} \le \frac{1}{2}$ via `csSup_le`: first witnessing nonemptiness of the feasible set at $c = 0$ (since $0 \cdot {|A|} \le {|\lbrace x \in A \mid 0 \in x \rbrace|}$ for every $A$), and then instantiating any feasible $c$ on the minimal $1$-element power-set witness $U = \lbrace 0 \rbrace$:

```math
A = \mathcal{P}(\{0\}) = \bigl\{\emptyset,\ \{0\}\bigr\}.
```

Because $A \neq \lbrace \emptyset \rbrace$, $A$ is closed under unions, and ${|A|} = 2$ (discharged by kernel `decide`), every $i \in \mathbb{N}$ satisfies $\lbrace x \in A \mid i \in x \rbrace \subseteq \lbrace \lbrace 0 \rbrace \rbrace$ and hence ${|\lbrace x \in A \mid i \in x \rbrace|} \le 1$. Therefore $2c \le 1$, yielding $c \le \frac{1}{2}$.

## Upstream Fidelity (`google-deepmind/formal-conjectures`)

The definition `Constant6a.C6a` and theorem statement `Constant6a.c6a_upper_bound` in `Challenge.lean` and `Constant6aUpperBound/Basic.lean` are copied verbatim from [`FormalConjectures/OptimizationConstants/6a.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/OptimizationConstants/6a.lean) (verified at commit `08428abdc29fc34c0175bb67431db3b3d0406801`) [[FC2026]](#references), omitting only `FormalConjecturesUtil` benchmark attributes (`@[optimization_constant]`, `@[category]`) so `Challenge.lean` imports solely Mathlib.

## Repository Map

- `Challenge.lean`: human-auditable statement surface (`sorry`) checked by `lake comparator`.
- `Constant6aUpperBound/Basic.lean`: kernel-verified proof of `Constant6a.c6a_upper_bound`.
- `Constant6aUpperBound.lean`: root library module re-exporting `Constant6aUpperBound.Basic`.
- `Solution.lean`: comparator solution entrypoint re-exporting `Constant6aUpperBound`.
- `comparator.json`: `lake comparator` target declaration and permitted-axiom configuration.
- `formalization.yaml`: Palomar `v0.4` provenance, authorship, automation, and review metadata.

## Verification

`Challenge.lean` contains one deliberate statement-surface `sorry`; `Constant6aUpperBound/Basic.lean` and `Solution.lean` contain no `sorry`, no `native_decide`, and no axioms beyond `propext`, `Classical.choice`, and `Quot.sound`.

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build
ruby scripts/validate-formalization.rb
./scripts/verify-comparator.sh
```

The repository follows the Palomar statement/solution workflow. When a snapshot is ready for registry review, submit its immutable commit through the [Palomar submission form](https://submit.palomar-registry.org/).

## References

- **[F1995]** Péter Frankl, *Extremal set systems*, in R. L. Graham, M. Grötschel, and L. Lovász (eds.), *Handbook of Combinatorics*, Vol. 2, Elsevier, Amsterdam, 1995, pp. 1293–1329.
- **[BS2015]** Henning Bruhn and Oliver Schaudt, *The Journey of the Union-Closed Sets Conjecture*, *Graphs and Combinatorics* **31**(6) (2015), 2043–2074 ([arXiv:1309.3297](https://arxiv.org/abs/1309.3297)).
- **[Tao6a]** Terence Tao (ed.), *Optimization Problem 6a: Union-closed sets constant*, [teorth.github.io/optimizationproblems/constants/6a.html](https://teorth.github.io/optimizationproblems/constants/6a.html).
- **[FC2026]** The Formal Conjectures Authors, [`FormalConjectures/OptimizationConstants/6a.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/OptimizationConstants/6a.lean), [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures) (commit `08428abdc29fc34c0175bb67431db3b3d0406801`).

## Provenance & License

Formalized by Samuel Bevins and Yunus Bidav using a local swarm running `Qwen4-35B-A3B` and `Goedel-Prover-V2-8B`, and verified against [`FormalConjectures/OptimizationConstants/6a.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/OptimizationConstants/6a.lean) in [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures).

Licensed under the Apache License 2.0 (see `LICENSE`), matching [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures).
