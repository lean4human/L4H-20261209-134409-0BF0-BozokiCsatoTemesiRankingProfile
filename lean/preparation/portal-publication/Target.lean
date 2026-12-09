import Mathlib

open MeasureTheory ProbabilityTheory
open scoped BigOperators

universe u

/-- Roles in decreasing order for the coordinates XYZ, XZY, YXZ, YZX, ZXY, ZYX. -/
def BozokiCsatoTemesi.rankOrder : Fin 6 → Fin 3 → Fin 3 :=
  ![![0, 1, 2], ![0, 2, 1], ![1, 0, 2], ![1, 2, 0], ![2, 0, 1], ![2, 1, 0]]

/-- The real probability of each strict ranking of three random variables. -/
noncomputable def BozokiCsatoTemesi.realRankProfile {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) (X : Fin 3 → Ω → ℝ) : Fin 6 → ℝ :=
  fun t => μ.real {ω | X (BozokiCsatoTemesi.rankOrder t 1) ω <
      X (BozokiCsatoTemesi.rankOrder t 0) ω ∧
    X (BozokiCsatoTemesi.rankOrder t 2) ω < X (BozokiCsatoTemesi.rankOrder t 1) ω}

/-- The probability of a strictly decreasing draw from three finite weights. -/
def BozokiCsatoTemesi.rankMass (a b c : Fin 15 → ℝ) : ℝ :=
  ∑ x, ∑ y, ∑ z, if z < y ∧ y < x then a x * b y * c z else 0

/-- Nonnegative weights of total mass one. -/
def BozokiCsatoTemesi.isProbability (p : Fin 15 → ℝ) : Prop :=
  (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1

/-- The profiles given by the six cubic equations with at most five faces per die. -/
def BozokiCsatoTemesi.finiteTest15 : Set (Fin 6 → ℝ) :=
  {v | ∃ a b c : Fin 15 → ℝ,
    BozokiCsatoTemesi.isProbability a ∧
    BozokiCsatoTemesi.isProbability b ∧
    BozokiCsatoTemesi.isProbability c ∧
    (Finset.univ.filter fun i => 0 < a i).card ≤ 5 ∧
    (Finset.univ.filter fun i => 0 < b i).card ≤ 5 ∧
    (Finset.univ.filter fun i => 0 < c i).card ≤ 5 ∧
    ![BozokiCsatoTemesi.rankMass a b c, BozokiCsatoTemesi.rankMass a c b,
      BozokiCsatoTemesi.rankMass b a c, BozokiCsatoTemesi.rankMass b c a,
      BozokiCsatoTemesi.rankMass c a b, BozokiCsatoTemesi.rankMass c b a] = v}

/-- Bozóki–Csató–Temesi, Problem 5. A simplex profile passes the finite test
whenever it has a real realization, and a passing profile has a finite realization. -/
def wishpool_target_prop : Prop :=
  ∀ (v : Fin 6 → ℝ), ((∀ t, 0 ≤ v t) ∧ ∑ t, v t = 1) →
    (∀ {Ω : Type u} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
      (X : Fin 3 → Ω → ℝ), (∀ i, Measurable (X i)) → iIndepFun X μ →
      BozokiCsatoTemesi.realRankProfile μ X = v → v ∈ BozokiCsatoTemesi.finiteTest15) ∧
    (v ∈ BozokiCsatoTemesi.finiteTest15 →
      ∃ (μ : Measure (Fin 3 → Fin 15)) (X : Fin 3 → (Fin 3 → Fin 15) → ℝ),
        IsProbabilityMeasure μ ∧ (∀ i, Measurable (X i)) ∧ iIndepFun X μ ∧
          BozokiCsatoTemesi.realRankProfile μ X = v)
