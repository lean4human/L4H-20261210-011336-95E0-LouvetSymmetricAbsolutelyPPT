import Mathlib

open scoped Matrix ComplexOrder

/- Definitions adapted from TrureTuring (Apache-2.0),
   D5/S3/Quantum/Entanglement/AbsoluteSeparability/LouvetSymmetricAbsolutelyPPT.lean
   and its two symmetric PPT modules at 127a4c4469f9961df7d842b65d95551a569210a7. -/

/-- A vector invariant under all permutations of tensor sites. -/
def LouvetSAPPT.IsSymmetricVector {N d : ℕ} (v : (Fin N → Fin d) → ℂ) : Prop :=
  ∀ σ : Equiv.Perm (Fin N), ∀ x, v (x ∘ σ) = v x

/-- A matrix whose columns lie in the symmetric subspace. -/
def LouvetSAPPT.IsSymmetricOperator {N d : ℕ}
    (ρ : Matrix (Fin N → Fin d) (Fin N → Fin d) ℂ) : Prop :=
  ∀ y, LouvetSAPPT.IsSymmetricVector (fun x => ρ x y)

/-- A unitary preserving the symmetric subspace. -/
def LouvetSAPPT.IsSymmetricUnitary {N d : ℕ}
    (U : Matrix (Fin N → Fin d) (Fin N → Fin d) ℂ) : Prop :=
  U ∈ Matrix.unitaryGroup (Fin N → Fin d) ℂ ∧
    ∀ v, LouvetSAPPT.IsSymmetricVector v → LouvetSAPPT.IsSymmetricVector (U *ᵥ v)

/-- Partial transpose on the tensor sites in S. -/
def LouvetSAPPT.partialTransposeOn {N d : ℕ} (S : Finset (Fin N))
    (ρ : Matrix (Fin N → Fin d) (Fin N → Fin d) ℂ) :
    Matrix (Fin N → Fin d) (Fin N → Fin d) ℂ :=
  fun x y => ρ (S.piecewise y x) (S.piecewise x y)

/-- Positive partial transpose across every bipartition. -/
def LouvetSAPPT.IsFullyPPT {N d : ℕ}
    (ρ : Matrix (Fin N → Fin d) (Fin N → Fin d) ℂ) : Prop :=
  ∀ S : Finset (Fin N), (LouvetSAPPT.partialTransposeOn S ρ).PosSemidef

/-- Positive partial transpose across every bipartition after each symmetry-preserving unitary. -/
def LouvetSAPPT.IsSAPPT {N d : ℕ}
    (ρ : Matrix (Fin N → Fin d) (Fin N → Fin d) ℂ) : Prop :=
  ∀ U, LouvetSAPPT.IsSymmetricUnitary U → LouvetSAPPT.IsFullyPPT (U * ρ * Uᴴ)

/-- The dimension of the symmetric subspace of N qudits of local dimension d. -/
def LouvetSAPPT.D (N d : ℕ) : ℕ := (N + d - 1).choose (d - 1)

/-- The threshold in Conjecture 1. -/
noncomputable def LouvetSAPPT.pmin (N d : ℕ) : ℝ :=
  1 / (1 + 2 * ((LouvetSAPPT.D N d : ℝ) * (N.choose (N / 2) : ℝ))⁻¹)

/-- Conjecture 1 of arXiv:2411.16461v2. The polynomial records the full spectrum. -/
def wishpool_target_prop : Prop :=
  ∀ N d : ℕ, 2 ≤ N → 2 ≤ d → ∀ p : ℝ, LouvetSAPPT.pmin N d ≤ p → p ≤ 1 →
    ∀ ρ : Matrix (Fin N → Fin d) (Fin N → Fin d) ℂ,
      ρ.PosSemidef → LouvetSAPPT.IsSymmetricOperator ρ →
      ρ.charpoly =
        (Polynomial.X - Polynomial.C (((1 - ((LouvetSAPPT.D N d : ℝ) - 1) * p /
          LouvetSAPPT.D N d) : ℝ) : ℂ)) *
          (Polynomial.X - Polynomial.C (((p / LouvetSAPPT.D N d) : ℝ) : ℂ)) ^
            (LouvetSAPPT.D N d - 1) *
          Polynomial.X ^ (d ^ N - LouvetSAPPT.D N d) →
      LouvetSAPPT.IsSAPPT ρ
