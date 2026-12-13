import RationalLimit

/- Exact upper enclosures for the exponential terms of Theorem 2.
   No real-valued oracle or native evaluation is used. -/
namespace EdenRanges
open MeasureTheory
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192

theorem exp_certificate (x r b : ℝ) (hx : 0 ≤ x) (hr : 0 < r)
    (ht : r ≤ ∑ i ∈ Finset.range 16, (x/64)^i / (i.factorial:ℝ))
    (hb : 1 / r^64 ≤ b) : Real.exp (-x) ≤ b := by
  have h : r ≤ Real.exp (x / 64) :=
    ht.trans (Real.sum_le_exp_of_nonneg (by positivity) 16)
  have he : r^64 ≤ Real.exp x := by
    have hp := pow_le_pow_left₀ hr.le h 64
    rw [← Real.exp_nat_mul, show ((64:ℕ):ℝ) * (x / 64) = x by norm_num; ring] at hp
    exact hp
  rw [Real.exp_neg, ← one_div]
  exact (one_div_le_one_div_of_le (by positivity) he).trans hb

theorem early326 : Real.exp (-(10946712771917/10^12)) ≤ 17615827471/10^15 := by
  apply exp_certificate _ (1186541041943583/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem early327 : Real.exp (-(9573863171917/10^12)) ≤ 69522287600/10^15 := by
  apply exp_certificate _ (1161359860509252/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem line712 : Real.exp (-(5309940397047/10^12)) ≤ 4942221279885/10^15 := by
  apply exp_certificate _ (1086506842787151/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem line810 : Real.exp (-(6681940397047/10^12)) ≤ 1253343627255/10^15 := by
  apply exp_certificate _ (1110050287890470/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem line800 : Real.exp (-(20541940397047/10^12)) ≤ 1198806/10^15 := by
  apply exp_certificate _ (1378461219511229/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem point102 : Real.exp (-(5306656569084/10^12)) ≤ 4958477360802/10^15 := by
  apply exp_certificate _ (1086451095755593/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem point165 : Real.exp (-(5610448250463/10^12)) ≤ 3659428649449/10^15 := by
  apply exp_certificate _ (1091620461209227/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem point_old : Real.exp (-(10432538431086/10^12)) ≤ 29458194625/10^15 := by
  apply exp_certificate _ (1177046592122981/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem side_time : Real.exp (-(14474506149634/10^12)) ≤ 517370726/10^15 := by
  apply exp_certificate _ (1253781467381017/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

theorem side_height : Real.exp (-(33585999077857/10^12)) ≤ 3/10^15 := by
  apply exp_certificate _ (1690089076596984/10^15) _ <;>
    norm_num [Finset.sum_range_succ, Nat.factorial]

end EdenRanges
