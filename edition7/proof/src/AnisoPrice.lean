import AnisoSum
import TiltSix

/-! Counting five eastern exits. The west and transverse marks are charged
at least 11.95 additional units in the logarithmic budget. -/
open Real OAI.PlanarFPP
noncomputable section
namespace EdenSkew
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 14000

def cap : ℝ := 1609457914/1000000000
def gap : ℝ := 1195/100

theorem five : log 5 + 1/50000 ≤ cap := by
  have low := EdenFitted.Rate.log_lb (x := 3/125) (by norm_num)
  rw [show 1+(3:ℝ)/125 = 2^7/5^3 by norm_num,log_div (by norm_num) (by norm_num),
      log_pow,log_pow] at low
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ] at low
  unfold cap
  linarith only [low,log_two_lt_d9]

theorem tail : exp (-gap) ≤ 1/150000 := by
  have h : log 150000 ≤ gap := by
    have hi := EdenTilt.nine
    rw [show (9:ℝ)=3^2 by norm_num,log_pow] at hi
    norm_num [EdenTilt.cap] at hi
    have hf := five
    unfold cap at hf
    rw [show (150000:ℝ) = 3 * 5^5 * 2^4 by norm_num,
        log_mul (by norm_num) (by norm_num),log_mul (by norm_num) (by norm_num),
        log_pow,log_pow]
    norm_num [gap]
    linarith only [hi,hf,log_two_lt_d9]
  rw [exp_neg,← one_div]
  exact one_div_le_one_div_of_le (by norm_num) ((log_le_iff_le_exp (by norm_num)).mp h)

theorem count_price : 5*exp (-cap)+15*exp (-cap-gap) ≤ 1 := by
  rw [sub_eq_add_neg,exp_add,exp_neg cap,← one_div]
  have hp := exp_le_exp.mpr five
  rw [exp_add,exp_log (by norm_num : (0:ℝ)<5)] at hp
  have big : 5+15*exp (-gap) ≤ exp cap := by
    linarith only [hp,tail,add_one_le_exp (1/50000)]
  calc
    _ = (5+15*exp (-gap))/exp cap := by ring
    _ ≤ _ := (div_le_one (exp_pos _)).mpr big

def east (m : Mark) : Bool := (!m.1) && (!m.2.1)

theorem counts :
    (Finset.univ.filter fun m : Mark => east m).card = 5 ∧
    (Finset.univ.filter fun m : Mark => ¬east m).card = 15 := by decide +kernel

theorem west (g : Grid) (m : Mark) (flat : m.1 = false) (h : ¬east m) :
    (g.move m).1 = -(g.L:ℤ) := by
  have t : m.2.1 = true := by
    cases ht : m.2.1 <;> simp [east,flat,ht] at h ⊢
  simp only [Grid.move,EdenBoxes.offset,flat,t,Bool.false_eq_true,ite_false,ite_true,Grid.L]
  omega

variable {g : Grid} {θ s : ℝ}

def horizontal (g : Grid) (s : ℝ) :=
  log (1+s) * EdenPlane.crossing g.T g.L

def vertical (g : Grid) (s : ℝ) :=
  log (1+s) * EdenPlane.crossing g.T (4*g.R)

theorem always (m : Mark)
    (x : θ*(g.L:ℝ)+cap ≤ horizontal g s)
    (y : θ*(g.L:ℝ)+cap+gap ≤ vertical g s) :
    θ*(g.L:ℝ)+cap ≤ log (1+s) * g.stage m := by
  by_cases h : m.1
  · have positive : 0 ≤ gap := by norm_num [gap]
    simpa only [vertical,Grid.stage,Grid.distance,h,if_true] using
      (show θ*(g.L:ℝ)+cap ≤ vertical g s by linarith only [positive,y])
  · simpa only [horizontal,Grid.stage,Grid.distance,if_neg h] using x

theorem counted (ht : 0 ≤ θ) (size : 40 ≤ θ*(g.L:ℝ))
    (x : θ*(g.L:ℝ)+cap ≤ horizontal g s)
    (y : θ*(g.L:ℝ)+cap+gap ≤ vertical g s) :
    total g s θ ≤ 1 := by
  have move (m : Mark) : θ * ((g.move m).1:ℝ) ≤ θ * g.L :=
    mul_le_mul_of_nonneg_left (by exact_mod_cast g.dx m) ht
  have good (m : Mark) : tariff g s θ m ≤ exp (-cap) := by
    apply exp_le_exp.mpr
    linarith only [move m,always m x y]
  have bad (m : Mark) (hn : ¬east m) : tariff g s θ m ≤ exp (-cap-gap) := by
    apply exp_le_exp.mpr
    cases h : m.1
    · rw [west g m h hn,Int.cast_neg,Int.cast_natCast]
      have small : gap ≤ 80 := by norm_num [gap]
      linarith only [size,small,always m x y]
    · simp only [Grid.stage,Grid.distance,h,if_true]
      unfold vertical at y
      linarith only [y,move m]
  unfold total
  rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (fun m : Mark => east m)]
  refine le_trans (add_le_add ?_ ?_) count_price
  · refine le_trans (Finset.sum_le_card_nsmul _ _ _ (fun m _ => good m)) ?_
    rw [counts.1,nsmul_eq_mul,Nat.cast_ofNat]
  · refine le_trans (Finset.sum_le_card_nsmul _ _ _ (fun m h => bad m (Finset.mem_filter.mp h).2)) ?_
    rw [counts.2,nsmul_eq_mul,Nat.cast_ofNat]

theorem horizon (size : 40 ≤ θ*(g.L:ℝ))
    (x : θ*(g.L:ℝ)+cap ≤ horizontal g s)
    (y : θ*(g.L:ℝ)+cap+gap ≤ vertical g s) :
    total g s 0 ≤ exp (-θ * g.L/2) := by
  have bound (m : Mark) (_ : m ∈ Finset.univ) : tariff g s 0 m ≤ exp (-(θ*g.L+cap)) := by
    apply exp_le_exp.mpr
    rw [zero_mul,zero_sub]
    exact neg_le_neg (always m x y)
  unfold total
  refine le_trans (Finset.sum_le_card_nsmul _ _ _ bound) ?_
  rw [Finset.card_univ,show Fintype.card Mark = 20 by decide +kernel,nsmul_eq_mul,Nat.cast_ofNat]
  have p : (20:ℝ) ≤ exp (θ*g.L/2+cap) := by
    refine le_trans ?_ (add_one_le_exp _)
    unfold cap
    linarith only [size]
  refine le_trans (mul_le_mul_of_nonneg_right p (exp_pos _).le) ?_
  rw [← exp_add]
  exact le_of_eq (congrArg exp (by ring))

theorem four (hs : 0 < s) (ht : 0 ≤ θ) (size : 40 ≤ θ*(g.L:ℝ))
    (x : θ*(g.L:ℝ)+cap ≤ horizontal g s)
    (y : θ*(g.L:ℝ)+cap+gap ≤ vertical g s) :
    θ/s ≤ EdenAxis.mu :=
  axial hs ht (counted ht size x y) (horizon size x y)

end EdenSkew
#check EdenSkew.four
#print axioms EdenSkew.five
#print axioms EdenSkew.tail
#print axioms EdenSkew.four
