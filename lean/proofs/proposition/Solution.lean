-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Quantum.Magic.CliffordThirdMomentAggregateRefutation

open scoped ComplexOrder
open D5.S3.Quantum.Magic.CliffordThirdMomentAggregateRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  let : Fact (Nat.Prime 5) := ⟨by decide⟩
  intro h
  have hbound := h 5 (by decide) 2 (by decide) psi normalized_psi
  change (6 : ℂ) ≤ kappaIso 5 2 psi at hbound
  rw [kappa_iso, Complex.le_def] at hbound
  norm_num at hbound
