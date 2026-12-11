-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.SpinChains.WStateTIMPSBondDimension

/-- The pinned result uses n = 7, d = 3, A₀ = E₁₂ + E₂₁ + E₂₃, and A₁ = E₃₁ / √7.
The conjectured minimum is 4 at n = 7. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.SpinChains.WStateTIMPSBondDimension.result
  intro n d A hn hA
  have hnPos : 0 < n := lt_of_lt_of_le (by decide : 0 < 2) hn
  exact (h n hnPos).2 d A hA
