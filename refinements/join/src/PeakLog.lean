import PeakMargin
namespace EdenPeak
set_option maxHeartbeats 2000000
theorem logarithm42 :
    384334085775197/1000000000000000 < Real.log (100/59) / newRate ∧
    Real.log (100/59) / newRate < 384334085775198/1000000000000000 := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 15
  have H := Real.log_div_le_sum_range_add (x := 41/159) (by norm_num) (by norm_num) 15
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h H
  have l : newRate * (384334085775197/1000000000000000)/2 <
      ∑ i ∈ Finset.range 15, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1) := by
    norm_num [newRate_eq,Finset.sum_range_succ]
  have u : (∑ i ∈ Finset.range 15, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1)) +
      (41/159:ℝ)^(2*15+1)/(1-(41/159)^2) <
      newRate * (384334085775198/1000000000000000)/2 := by
    norm_num [newRate_eq,Finset.sum_range_succ]
  rw [lt_div_iff₀ newRate_pos,div_lt_iff₀ newRate_pos]
  constructor
  · linarith only [l.trans_le h]
  · linarith only [H.trans_lt u]

end EdenPeak
#print axioms EdenPeak.logarithm42
