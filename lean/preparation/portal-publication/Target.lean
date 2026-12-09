import Mathlib

open scoped BigOperators ComplexConjugate
open _root_.Matrix

/-- Trace preservation for a qubit channel specified by four Kraus operators. -/
def WildeCoherentTriangle.IsKrausChannel
    (K : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
  ∑ k, (K k)ᴴ * K k = 1

/-- Kraus isometry tensored with the identity on the reference system. -/
noncomputable def WildeCoherentTriangle.extend {R : Type}
    (K : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ)
    (ψ : R × Fin 2 → ℂ) : R × Fin 2 × Fin 4 → ℂ :=
  fun x => ∑ a, K x.2.2 x.2.1 a * ψ (x.1, a)

open Classical in
private noncomputable def WildeCoherentTriangle.amplitude {R E : Type}
    [Fintype R] [Fintype E]
    (K : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ) (ψ : R × Fin 2 → ℂ)
    (V : Matrix (R × Fin 2 × E × Fin 2) (R × Fin 2 × E × Fin 2) ℂ)
    (e0 : E) (f : Fin 2) : R × Fin 2 × E → ℂ :=
  fun x => ∑ b, ∑ k, conj (K k b x.2.1) *
    (∑ y : R × Fin 2 × E × Fin 2,
      V (x.1, b, x.2.2, f) y *
        (if y.2.2.1 = e0 ∧ y.2.2.2 = 0 then
          WildeCoherentTriangle.extend K ψ (y.1, y.2.1, k) else 0))

/-- Equation (17), with the plus-state preparation and the Bell projection. -/
noncomputable def WildeCoherentTriangle.successProbability {R E : Type}
    [Fintype R] [Fintype E] [DecidableEq R] [DecidableEq E]
    (K0 K1 : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ) (ψ : R × Fin 2 → ℂ)
    (V : Matrix.unitaryGroup (R × Fin 2 × E × Fin 2) ℂ) (e0 : E) : ℝ :=
  (1 / 4 : ℝ) * ∑ x : R × Fin 2 × E,
    ‖WildeCoherentTriangle.amplitude K0 ψ V.val e0 0 x +
      WildeCoherentTriangle.amplitude K1 ψ V.val e0 1 x‖ ^ 2

/-- Equation (18), optimized over finite reference and pointed ancillary systems. -/
noncomputable def WildeCoherentTriangle.coherentValue
    (K0 K1 : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  sSup {p : ℝ | ∃ (R E : Type) (_ : Fintype R) (_ : Fintype E)
    (_ : DecidableEq R) (_ : DecidableEq E) (e0 : E)
    (ψ : R × Fin 2 → ℂ) (V : Matrix.unitaryGroup (R × Fin 2 × E × Fin 2) ℂ),
    (∑ x, ‖ψ x‖ ^ 2) = 1 ∧ p = WildeCoherentTriangle.successProbability K0 K1 ψ V e0}

/-- The qubit triangle inequality required by Wilde's metric question in Section VI. -/
def wishpool_target_prop : Prop :=
  ∀ K1 K2 K3 : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ,
    WildeCoherentTriangle.IsKrausChannel K1 →
    WildeCoherentTriangle.IsKrausChannel K2 →
    WildeCoherentTriangle.IsKrausChannel K3 →
    WildeCoherentTriangle.coherentValue K1 K3 - 1/2 ≤
      (WildeCoherentTriangle.coherentValue K1 K2 - 1/2) +
      (WildeCoherentTriangle.coherentValue K2 K3 - 1/2)
