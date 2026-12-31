import Anytime7

/-! Splitting off powers of two keeps the odd-series argument small.
It improves the integer lower threshold at short distances. -/
noncomputable section
namespace V7Anytime
open Real EdenDistance EdenFitted.Rate
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 30000

def under (x : ℝ) (j : ℕ) := j*odd3 1 + odd3 (x/2^j-1)

theorem lowerLog {x : ℝ} {j : ℕ} (h : 2^j ≤ x) :
    under x j ≤ log x := by
  have p : 0 < (2:ℝ)^j := by positivity
  have pos := p.trans_le h
  have a := log_lb (x:=x/2^j-1) (sub_nonneg.mpr ((one_le_div p).mpr h))
  have b := log_lb (x:=1) (by norm_num)
  rw [show (1:ℝ)+1=2 by norm_num] at b
  rw [show 1+(x/2^j-1)=x/2^j by ring, log_div pos.ne' p.ne', log_pow] at a
  unfold under
  linarith only [a,mul_le_mul_of_nonneg_left b (Nat.cast_nonneg j)]

def Better (n k j i : ℕ) (p t r a b : ℝ) : Prop :=
  Check n k j p t r 0 b ∧ 0<a ∧
  2^i ≤ n*lowerRate/a ∧ bend r ≤ under (n*lowerRate/a) i

theorem splitCheck {n k j i : ℕ} {p t r a b : ℝ}
    (h : Better n k j i p t r a b) : Bounds n a b := by
  obtain ⟨test,ha,hb,hcost⟩ := h
  refine ⟨?_,(checked test).2⟩
  unfold Check at test
  dsimp only at test
  obtain ⟨hn,hk,hj,_,_,hr,_,_,hs,_⟩ := test
  have hd : 0<δ := by norm_num [δ]
  have hm : 0<lowerRate := by norm_num [lowerRate]
  have x : 2*lineLog δ n ≤ (n:ℝ)*lowerRate*r^2 :=
    (mul_le_mul_of_nonneg_left (add_le_add (dominates (by positivity) hk)
        (dominates (by positivity) hj)) (by norm_num : (0:ℝ)≤2)).trans hs
  have rd : radius lowerRate (lineLog δ n) n ≤ r := by
    apply (Real.sqrt_le_iff).2
    refine ⟨hr,?_⟩
    rwa [div_le_iff₀ hm,← mul_div_assoc,div_le_iff₀ (by positivity),
      show r^2*lowerRate*n = n*lowerRate*r^2 by ring]
  have br : bend (radius lowerRate (lineLog δ n) n) ≤ bend r := by
    have pos : 0 ≤ radius lowerRate (lineLog δ n) n := Real.sqrt_nonneg _
    unfold bend
    gcongr
  have q := (Real.le_log_iff_exp_le (by positivity : 0<(n:ℝ)*lowerRate/a)).mp
    (br.trans (hcost.trans (lowerLog hb)))
  rw [low,EdenDistance.lower,earlyTime,exp_neg,mul_right_comm,← div_eq_mul_inv,
     le_div_iff₀ (by positivity),mul_comm a,mul_comm lowerRate]
  exact (le_div_iff₀ ha).mp q

end V7Anytime
#print axioms V7Anytime.lowerLog
#print axioms V7Anytime.splitCheck
