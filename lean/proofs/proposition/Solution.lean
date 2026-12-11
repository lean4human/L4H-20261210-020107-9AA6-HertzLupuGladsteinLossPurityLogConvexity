-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.QuantumChannels.FockAttenuator.LossPurityLogConvexityRefutation

open scoped BigOperators ENNReal InnerProductSpace
open D5.S3.Quantum.QuantumChannels.FockAttenuator.BeamSplitter
  (beamSplitter beamUnitary_fock fockPair fockExpansion)
open D5.S3.Quantum.QuantumChannels.FockAttenuator.LossPurityLogConvexityRefutation
  (result)

private noncomputable def pinnedSplitters : HertzLossPurity.Splitters :=
  fun T => beamSplitter T.1 T.2

private theorem pinnedVacuumAction : HertzLossPurity.HasVacuumAction pinnedSplitters := by
  intro T n
  change beamSplitter T.1 T.2 (fockPair n 0) =
    fockExpansion (Real.sqrt T.1) (Real.sqrt (1 - T.1)) n 0
  unfold beamSplitter
  exact beamUnitary_fock _ _ _ _ _

private theorem finiteLossAgrees {k : ℕ} (p : Fin k → ℝ) (φ : Fin k → HertzLossPurity.Fock)
    (T : HertzLossPurity.Transmission) :
    HertzLossPurity.loss pinnedSplitters p φ T =
      D5.S3.Quantum.QuantumChannels.FockAttenuator.LossPurityLogConvexityRefutation.loss
        p φ T.1 T.2 := by
  unfold HertzLossPurity.loss
  rw [tsum_fintype] <;> rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hTarget
  apply result
  intro k p φ hNonneg hWeight hUnit
  have hSum : HasSum p 1 := by
    rw [← hWeight]
    exact hasSum_fintype p
  obtain ⟨P, hPurity, _, hConvex⟩ :=
    hTarget pinnedSplitters pinnedVacuumAction (Fin k) p φ hNonneg hSum hUnit
  refine ⟨P, ?_, hConvex⟩
  intro T hT
  let τ : HertzLossPurity.Transmission := ⟨T, hT⟩
  have hTrace := hPurity τ
  change HasSum (fun n : ℕ =>
    inner ℂ (HertzLossPurity.basis n)
      ((HertzLossPurity.loss pinnedSplitters p φ τ ∘L HertzLossPurity.loss pinnedSplitters p φ τ)
        (HertzLossPurity.basis n))) (P T : ℂ) at hTrace
  rw [finiteLossAgrees] at hTrace
  exact hTrace
