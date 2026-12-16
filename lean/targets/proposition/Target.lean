import Mathlib

-- These definitions follow the Formal Conjectures formulation of Erdős Problem 1189.
def Erdos1189.IsCoveringSet (M : Finset ℕ) : Prop :=
  (∀ m ∈ M, 1 < m) ∧ ∃ a : ℕ → ℤ, ∀ z : ℤ, ∃ m ∈ M, z ≡ a m [ZMOD m]

def Erdos1189.IsIrreducibleCoveringSet (M : Finset ℕ) : Prop :=
  Erdos1189.IsCoveringSet M ∧ ∀ N : Finset ℕ, N ⊂ M → ¬ Erdos1189.IsCoveringSet N

-- The divisor finset of zero is empty and cannot cover the integers.
def wishpool_target_prop : Prop :=
  {n : ℕ | Erdos1189.IsIrreducibleCoveringSet (n.divisors.filter (1 < ·))}.Infinite
