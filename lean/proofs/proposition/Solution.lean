-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.FundamentalBijection.ThetaCube

open D5.S3.Combinatorics D5.S3.Combinatorics.FundamentalBijection

private theorem fixedAvoiders_eq (n : ℕ) (σ : List ℕ) :
    ArcherLaudone.fixedAvoiders n σ = ThetaFixedDefs.fixedAvoiders n 3 σ := by
  ext p
  have hcontains : ArcherLaudone.contains σ p ↔ ArrowWilfDefs.Contains σ [] σ.length p := by
    simp [ArcherLaudone.contains, ArrowWilfDefs.Contains]
  change (p.Perm (List.range' 1 n) ∧ ¬ ArcherLaudone.contains σ p ∧
      (ArcherLaudone.theta^[3]) p = p) ↔
    (p.Perm (List.range' 1 n) ∧ ¬ ArrowWilfDefs.Contains σ [] σ.length p ∧
      (ThetaFixedDefs.theta^[3]) p = p)
  rw [hcontains]
  rfl

private theorem series_eq (σ : List ℕ) :
    ArcherLaudone.series σ = ThetaFixedDefs.gf 3 σ := by
  unfold ArcherLaudone.series ThetaFixedDefs.gf
  congr 1
  funext n
  rw [fixedAvoiders_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro σ hσ
  rw [series_eq]
  exact ThetaCube.result σ hσ
