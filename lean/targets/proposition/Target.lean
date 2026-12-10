import Mathlib

open scoped BigOperators ENNReal InnerProductSpace

/- The tensor and Fock expansion below are adapted from TrureTuring,
revision 127a4c4469f9961df7d842b65d95551a569210a7, BeamSplitter.lean. -/

noncomputable abbrev HertzLossPurity.Fock := lp (fun _ : ℕ => ℂ) 2
noncomputable abbrev HertzLossPurity.TwoModes := lp (fun _ : ℕ => HertzLossPurity.Fock) 2
abbrev HertzLossPurity.Operator := HertzLossPurity.Fock →L[ℂ] HertzLossPurity.Fock
abbrev HertzLossPurity.Transmission := Set.Icc (0 : ℝ) 1
abbrev HertzLossPurity.Splitters := HertzLossPurity.Transmission →
  (HertzLossPurity.TwoModes ≃ₗᵢ[ℂ] HertzLossPurity.TwoModes)

noncomputable def HertzLossPurity.basis (n : ℕ) : HertzLossPurity.Fock := lp.single 2 n 1

noncomputable def HertzLossPurity.tensor (v w : HertzLossPurity.Fock) :
    HertzLossPurity.TwoModes := by
  exact ⟨fun n => w n • v, by
    apply memℓp_gen
    simp only [ENNReal.toReal_ofNat, Real.rpow_two]
    have hs := lp.hasSum_norm (p := (2 : ℝ≥0∞)) (by norm_num) w
    simp only [ENNReal.toReal_ofNat, Real.rpow_two] at hs
    exact (hs.summable.mul_right (‖v‖ ^ 2)).congr (fun n => by rw [norm_smul, mul_pow])⟩

noncomputable def HertzLossPurity.fockPair (m n : ℕ) : HertzLossPurity.TwoModes :=
  HertzLossPurity.tensor (HertzLossPurity.basis m) (HertzLossPurity.basis n)

/-- Fock expansion with transmission amplitude t and reflection amplitude r. -/
noncomputable def HertzLossPurity.fockExpansion (t r : ℝ) (m n : ℕ) : HertzLossPurity.TwoModes :=
  ∑ i : Fin (m + 1), ∑ j : Fin (n + 1),
    (((m.choose i : ℝ) * (n.choose j : ℝ) * t ^ (i : ℕ) * r ^ (m - i) *
        (-r) ^ (j : ℕ) * t ^ (n - j) *
        Real.sqrt ((i + j : ℕ).factorial : ℝ) *
        Real.sqrt ((m - i + (n - j) : ℕ).factorial : ℝ) /
        (Real.sqrt (m.factorial : ℝ) * Real.sqrt (n.factorial : ℝ)) : ℝ) : ℂ) •
      HertzLossPurity.fockPair (i + j) (m - i + (n - j))

/-- The action on the vacuum input determines the splitter on that input subspace. -/
def HertzLossPurity.HasVacuumAction (B : HertzLossPurity.Splitters) : Prop :=
  ∀ (T : HertzLossPurity.Transmission) (n : ℕ),
    B T (HertzLossPurity.fockPair n 0) =
      HertzLossPurity.fockExpansion (Real.sqrt T.1) (Real.sqrt (1 - T.1)) n 0

/-- Partial trace of a pure two-mode state over its second mode. -/
noncomputable def HertzLossPurity.partialTrace (v : HertzLossPurity.TwoModes) :
    HertzLossPurity.Operator :=
  ∑' j : ℕ, InnerProductSpace.rankOne ℂ (v j) (v j)

/-- Vacuum loss applied to a state described by a countable pure-state ensemble. -/
noncomputable def HertzLossPurity.loss {ι : Type} (B : HertzLossPurity.Splitters)
    (p : ι → ℝ) (φ : ι → HertzLossPurity.Fock)
    (T : HertzLossPurity.Transmission) : HertzLossPurity.Operator :=
  ∑' i, (p i : ℂ) • HertzLossPurity.partialTrace
    (B T (HertzLossPurity.tensor (φ i) (HertzLossPurity.basis 0)))

/-- The Fock-basis trace of the squared output converges to the real value P(T). -/
def HertzLossPurity.IsPurityCurve {ι : Type} (B : HertzLossPurity.Splitters)
    (p : ι → ℝ) (φ : ι → HertzLossPurity.Fock) (P : ℝ → ℝ) : Prop :=
  ∀ (T : HertzLossPurity.Transmission),
    let ρ := HertzLossPurity.loss B p φ T
    HasSum (fun n : ℕ => inner ℂ (HertzLossPurity.basis n)
      ((ρ ∘L ρ) (HertzLossPurity.basis n))) (P T.1 : ℂ)

/-- Conjecture 7 of arXiv:2501.02047v1, with single-mode states given by pure-state ensembles. -/
def wishpool_target_prop : Prop :=
  ∀ (B : HertzLossPurity.Splitters), HertzLossPurity.HasVacuumAction B →
    ∀ (ι : Type) [Countable ι] (p : ι → ℝ) (φ : ι → HertzLossPurity.Fock),
      (∀ i, 0 ≤ p i) → HasSum p 1 → (∀ i, ‖φ i‖ = 1) →
      ∃ P : ℝ → ℝ, HertzLossPurity.IsPurityCurve B p φ P ∧
        (∀ T ∈ Set.Icc (0 : ℝ) 1, 0 < P T) ∧
        ConvexOn ℝ (Set.Icc (0 : ℝ) 1) (fun T => Real.log (P T))
