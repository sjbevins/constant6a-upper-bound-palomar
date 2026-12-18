/-
Copyright 2026 The Formal Conjectures Authors, Samuel Bevins, and Yunus Bidav.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Tactic.Linarith

/-!
# Tao's Optimization Constant 6a — Upper Bound (`Constant6a.c6a_upper_bound`)

Standalone Mathlib statement surface for Palomar `lake comparator` verification,
matching `Constant6a.C6a` and `Constant6a.c6a_upper_bound` verbatim from
`google-deepmind/formal-conjectures` (`FormalConjectures/OptimizationConstants/6a.lean`
at commit `08428abdc29fc34c0175bb67431db3b3d0406801`), omitting only
`FormalConjecturesUtil` benchmark attributes (`@[optimization_constant]`, `@[category]`).

*References:*
- [Tao's Optimization Constant 6a](https://teorth.github.io/optimizationproblems/constants/6a.html)
- [F1995] Frankl, P., *Extremal set systems*. Handbook of Combinatorics (1995).
-/

@[expose] public section

open Finset

namespace Constant6a

/-- **Tao's Optimization Constant 6a / The union-closed sets conjecture**: the largest $c$ such
that every union-closed family $A \ne \{\emptyset\}$ of finite subsets of $\mathbb{N}$ (or any
infinite set/type) has an element that belongs to at least a $c$ fraction of its sets. -/
noncomputable def C6a : ℝ :=
  sSup {c : ℝ | ∀ (A : Finset (Finset ℕ)), A ≠ {∅} →
    (∀ᵉ (X ∈ A) (Y ∈ A), X ∪ Y ∈ A) → ∃ i, c * #A ≤ #{x ∈ A | i ∈ x}}

/-- The upper bound $C_{6a} \le 1/2$ [F1995]. It holds because in the family of all subsets of a
finite set, every element belongs to exactly half of the sets. -/
theorem c6a_upper_bound : C6a ≤ 1 / 2 := by
  sorry

end Constant6a
