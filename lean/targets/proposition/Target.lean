import Mathlib

open Matrix Unitary
open scoped ComplexOrder MatrixOrder

/-- The matrix geometric mean of A⁻¹ with B. -/
noncomputable def dumitruFrancoMerinoGmInv {n : ℕ}
    (A B : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  cfc (fun x : ℝ => x ^ (-(1 / 2 : ℝ))) A *
    cfc (fun x : ℝ => x ^ (1 / 2 : ℝ))
      (cfc (fun x : ℝ => x ^ (1 / 2 : ℝ)) A * B *
        cfc (fun x : ℝ => x ^ (1 / 2 : ℝ)) A) *
    cfc (fun x : ℝ => x ^ (-(1 / 2 : ℝ))) A

/-- The characterization for positive definite complex matrices of every finite size. -/
def wishpool_target_prop : Prop :=
  ∀ (f : ℝ → ℝ), ContinuousOn f (Set.Ioi 0) →
    (∀ x, 0 < x → 0 < f x) → f 1 = 1 →
    ((∀ (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℂ), A.PosDef → B.PosDef →
      let Y := dumitruFrancoMerinoGmInv A B
      (∃ a b : ℝ, cfc f Y * A * cfc f Y = a • A + b • B) ↔
        (A * B = B * A ∧ (spectrum ℝ Y).ncard ≤ 2)) ↔
      (Set.InjOn f (Set.Ioi 0) ∧
        Set.InjOn (fun x => f x / x) (Set.Ioi 0) ∧
        (StrictConvexOn ℝ (Set.Ioi 0) (fun s => f (Real.sqrt s) ^ 2) ∨
          StrictConcaveOn ℝ (Set.Ioi 0) (fun s => f (Real.sqrt s) ^ 2))))
