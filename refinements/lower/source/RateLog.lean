import RationalLimit

/-! Arithmetic controls for the lower endpoint. This file is independent of
the integer arrays. Both logarithmic bounds use the same thirteen terms. -/
namespace EdenVerify

set_option maxHeartbeats 2400000 in
theorem log_bracket :
    384333973715964/1000000000000000 < Real.log (100/59) / (13728496/10000000) ∧
    Real.log (100/59) / (13728496/10000000) < 384333973715965/1000000000000000 := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 13
  have H := Real.log_div_le_sum_range_add (x := 41/159) (by norm_num) (by norm_num) 13
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h H
  have l : (13728496/10000000) * (384333973715964/1000000000000000)/2 <
      ∑ i ∈ Finset.range 13, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1) := by
    norm_num [Finset.sum_range_succ]
  have u : (∑ i ∈ Finset.range 13, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1)) +
      (41/159:ℝ)^(2*13+1)/(1-(41/159)^2) <
      (13728496/10000000) * (384333973715965/1000000000000000)/2 := by
    norm_num [Finset.sum_range_succ]
  have hc : (0:ℝ) < 13728496/10000000 := by norm_num
  rw [lt_div_iff₀ hc, div_lt_iff₀ hc]
  constructor
  · linarith only [l.trans_le h]
  · linarith only [H.trans_lt u]

theorem log_sandwich :
    2/100000000000 < Real.log (100/59) - (13728496/10000000) * (3843339737/10000000000) ∧
    Real.log (100/59) - (13728496/10000000) * (3843339737/10000000000) < 4/100000000000 := by
  have hc : (0:ℝ) < 13728496/10000000 := by norm_num
  constructor
  · linarith only [(lt_div_iff₀ hc).mp log_bracket.1]
  · linarith only [(div_lt_iff₀ hc).mp log_bracket.2]

theorem log_floor :
    ⌊Real.log (100/59) / (13728496/10000000) * 10000000000⌋ = 3843339737 := by
  rw [Int.floor_eq_iff]
  norm_num
  constructor <;> linarith only [log_sandwich.1, log_sandwich.2]

/-- At the old rate the desired threshold lies above the logarithmic cutoff. -/
theorem old_rate_above :
    Real.log (100/59) < (13728500/10000000) * (3843339737/10000000000) := by
  linarith only [log_sandwich.2]

end EdenVerify
#check EdenVerify.log_floor
#print axioms EdenVerify.log_bracket
#print axioms EdenVerify.log_sandwich
#print axioms EdenVerify.log_floor
#print axioms EdenVerify.old_rate_above
