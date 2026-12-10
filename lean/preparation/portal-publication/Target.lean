import Mathlib

open Matrix
open scoped BigOperators Kronecker ComplexOrder

/-- The two effects of a measurement with outcomes +1 and −1 are positive semidefinite. -/
def rayLpoIsDichotomic (A : Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
  (1 + A).PosSemidef ∧ (1 - A).PosSemidef

noncomputable def rayLpoMeanA (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ)
    (A : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (trace (ρ * (A ⊗ₖ 1))).re

noncomputable def rayLpoMeanB (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (trace (ρ * (1 ⊗ₖ B))).re

noncomputable def rayLpoCorrel (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ)
    (A B : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (trace (ρ * (A ⊗ₖ B))).re

noncomputable def rayLpoChshCoeff : Fin 2 → Fin 2 → ℝ := ![![1, 1], ![1, -1]]

/-- The termwise symmetric local perception functional of Ray's equations (21) and (35). -/
noncomputable def rayLpoCHSH (ρ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ)
    (A B : Fin 2 → Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  ∑ x, ∑ y, rayLpoChshCoeff x y * rayLpoMeanA ρ (A x) * rayLpoMeanB ρ (B y) *
    rayLpoCorrel ρ (A x) (B y)

/-- The universal upper bound and its attainment for at least one admissible state and choice of settings. -/
def wishpool_target_prop : Prop :=
  (∀ ρ, ρ.PosSemidef → trace ρ = 1 → ∀ A B : Fin 2 → Matrix (Fin 2) (Fin 2) ℂ,
      (∀ x, rayLpoIsDichotomic (A x)) → (∀ y, rayLpoIsDichotomic (B y)) →
      rayLpoCHSH ρ A B ≤ 2) ∧
  (∃ ρ A B, ρ.PosSemidef ∧ trace ρ = 1 ∧
      (∀ x, rayLpoIsDichotomic (A x)) ∧ (∀ y, rayLpoIsDichotomic (B y)) ∧
      rayLpoCHSH ρ A B = 2)
