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
# Proof of `Constant6a.c6a_upper_bound` ($C_{6a} \le 1/2$)

Proves `Constant6a.c6a_upper_bound` matching `Challenge.lean` and
`google-deepmind/formal-conjectures` (`FormalConjectures/OptimizationConstants/6a.lean`)
using the two-set union-closed power set $A = \{\emptyset, \{0\}\}$.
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
  apply csSup_le
  · refine ⟨0, fun A _ _ => ⟨0, by simp⟩⟩
  · intro c hc
    let A : Finset (Finset ℕ) := {∅, {0}}
    have hne : A ≠ {∅} := by decide
    have huc : ∀ᵉ (X ∈ A) (Y ∈ A), X ∪ Y ∈ A := by decide
    obtain ⟨i, hi⟩ := hc A hne huc
    have hA : (#A : ℝ) = 2 := by
      have : #A = 2 := by decide
      exact_mod_cast this
    have hfilt : #{x ∈ A | i ∈ x} ≤ 1 := by
      have hsub : {x ∈ A | i ∈ x} ⊆ ({{0}} : Finset (Finset ℕ)) := by
        intro x hx
        simp only [mem_filter, mem_insert, mem_singleton, A] at hx ⊢
        rcases hx.1 with rfl | rfl
        · simp at hx
        · rfl
      exact (card_le_card hsub).trans (by simp)
    have hfiltR : (#{x ∈ A | i ∈ x} : ℝ) ≤ 1 := by exact_mod_cast hfilt
    rw [hA] at hi
    linarith

end Constant6a
