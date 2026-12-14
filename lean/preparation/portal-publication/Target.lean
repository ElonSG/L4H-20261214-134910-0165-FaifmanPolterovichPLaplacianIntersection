import Mathlib

open MeasureTheory Set
open scoped ContDiff

/-- Euclidean space with its Euclidean norm. -/
abbrev FaifmanPolterovichQuestion42First.Space (n : ℕ) := EuclideanSpace ℝ (Fin n)

open FaifmanPolterovichQuestion42First

/-- A convex body invariant under reflection through the origin. -/
def FaifmanPolterovichQuestion42First.IsOriginSymmetricConvexBody {n : ℕ} (K : Set (Space n)) : Prop :=
  Convex ℝ K ∧ IsCompact K ∧ (interior K).Nonempty ∧
    ∀ x ∈ K, -x ∈ K

noncomputable def FaifmanPolterovichQuestion42First.mass {n : ℕ}
    (p : ℝ) (K : Set (Space n)) (u : Space n → ℝ) : ℝ :=
  ∫ x in interior K, Real.rpow |u x| p ∂volume

noncomputable def FaifmanPolterovichQuestion42First.energy {n : ℕ}
    (p : ℝ) (K : Set (Space n)) (u : Space n → ℝ) : ℝ :=
  ∫ x in interior K, Real.rpow ‖fderiv ℝ u x‖ p ∂volume

/-- The first Dirichlet eigenvalue, expressed using smooth test functions.
For `1 < p` on a body with nonempty interior this equals the Sobolev infimum
by density of the smooth compactly supported functions in `W₀^{1,p}`. -/
noncomputable def FaifmanPolterovichQuestion42First.firstDirichletPLaplacian
    {n : ℕ} (p : ℝ) (K : Set (Space n)) : ℝ :=
  sInf {q : ℝ | ∃ u : Space n → ℝ,
    ContDiff ℝ ∞ u ∧ IsCompact (closure (Function.support u)) ∧
      closure (Function.support u) ⊆ interior K ∧
      0 < mass p K u ∧ q = energy p K u / mass p K u}

/-- Faifman–Polterovich, arXiv:2607.21539v2, §4.2, Question 4.2,
first question, printed and PDF page 36. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (_ : 0 < n) (p : ℝ) (_ : 1 < p) (_ : p ≠ 2)
    (K L : Set (Space n)),
    IsOriginSymmetricConvexBody K →
    IsOriginSymmetricConvexBody L →
    firstDirichletPLaplacian p (K ∩ L) ≤
      firstDirichletPLaplacian p K + firstDirichletPLaplacian p L
