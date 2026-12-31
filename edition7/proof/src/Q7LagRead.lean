import Q7LagCore
import Q7GainShift

/-! Read the signed price envelope in real units. For far-below inputs and
blanks use a lower bound which is valid for every lower height. -/
noncomputable section
namespace EdenQuad.Propagate
open Paid Gain Cash
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 24000

def residual (a : Tape) (h : ℤ) : Atm → ℝ
  | none => 0
  | some z => (val a (z.1-h,z.2):ℝ) / (money:ℝ)

theorem zero (e : Tape) (h : ℤ) : residual e h none = 0 := rfl

theorem vanish {e : Tape} {t : ℕ} (s : Safe t e) (h : ℤ) (p : Pt)
    (off : p.1 < h+6 ∨ h+(radius t:ℤ) < p.1) : residual e h (some p) = 0 := by
  have z := (safe_value s (p.1-h,p.2)).2 (by dsimp only;omega)
  rw [residual,z,Int.cast_zero,zero_div]

theorem mpos : 0 < (money:ℝ) := by norm_num [money]

theorem num_eval (a : Tape) (h : ℤ) (i : Row) (p : Pt) :
    act (weights01 (shiftRow01 i.h (table01 (cls i) (some p)))) (residual a h) *
      ((money:ℝ)*den01) = (num a (cls i) p (i.h-h):ℝ) := by
  rw [act_shiftRow01,← mul_assoc,mul_comm _ (money:ℝ),← act_mul]
  unfold num
  refine act_weights01 _ _ _ ?_
  rintro ⟨z,s⟩
  simp only [shiftAtm01,Option.map_some,residual]
  rw [show i.h+z-h = i.h-h+z by omega,mul_div_cancel₀ _ mpos.ne']

def coefficient (t : ℕ) : ℝ := rho^(discount t) * (1/50000)
theorem coeff_nonneg (t : ℕ) : 0 ≤ coefficient t :=
  mul_nonneg (pow_nonneg small.1.le _) (by norm_num)

theorem cost_bound {c : ℤ} {t : ℕ} (h : Bound c t) (u : Msk) (p : Pt) :
    (cut u p c:ℝ) ≤ coefficient t * Gain.weight u p * money := by
  have h0 : (c:ℝ) * 2^60 * 50000 * 200^discount t ≤ (money:ℝ) * 193^discount t := by
    exact_mod_cast h.2.1
  have b : (c:ℝ) ≤ coefficient t * (money:ℝ) / 2^60 := by
    unfold coefficient rho
    rw [div_pow]
    field_simp
    linarith only [h0]
  rw [cut,Int.cast_mul,Int.cast_natCast]
  refine (mul_le_mul_of_nonneg_right b (Nat.cast_nonneg _)).trans_eq ?_
  unfold Gain.weight
  ring

theorem grid_estimate {t : ℕ} {a b l : Tape} {c : ℤ} (ht : t < 55)
    (sa : Safe t a) (sb : Safe (t+1) b) (sl : Safe 60 l) (bound : Bound c t)
    (h : TestGrid t a b l c)
    (i : Row) (z : ℤ) (s : Fin 4) (d : ℤ) (ld : -12 ≤ d) (hd : d ≤ 13)
    (lj : -16 ≤ i.h-z) (hj : i.h-z ≤ (radius t:ℤ)+2) :
    act (weights01 (shiftRow01 i.h (table01 (cls i) (some (d,s))))) (residual a z) ≤
      (val (if d = -12 then l else b) (i.h-z+d,s):ℝ) / money +
      coefficient t * Gain.weight (cls i) (d,s) := by
  have e := on_grid ht sa sb sl bound h (cls i) s d (i.h-z) ld hd lj hj
  have u := (Int.cast_le (R := ℝ)).mpr e
  rw [Int.cast_mul,Int.cast_natCast,Int.cast_add] at u
  apply le_of_mul_le_mul_right _ (mul_pos mpos den01_real_pos)
  rw [num_eval,← mul_assoc,add_mul,div_mul_cancel₀ _ mpos.ne']
  have w := mul_le_mul_of_nonneg_left (cost_bound bound (cls i) (d,s)) den01_real_pos.le
  linarith only [w,u]

theorem local_estimate {t : ℕ} {a b : Tape} (ht : t < 55) (step : Step t a b)
    (i : Row) (z : ℤ) (lj : -16 ≤ i.h-z) (hj : i.h-z ≤ (radius t:ℤ)+2)
    (v : Atm) (normal : ∀ p, v = some p → p.1 ≤ i.h+13) :
    act (G i v) (residual a z) ≤ residual b z v + coefficient t * alpha i v := by
  obtain ⟨l,c,sl,m,cap,tests⟩ := step.witness
  have law := grid_estimate ht step.first step.second sl cap tests i z
  have h0 : -32 ≤ i.h-z+ -12 := by omega
  have h1 : i.h-z+ -12 ≤ 527 := by unfold radius at hj;omega
  rcases v with _ | ⟨y,s⟩
  · have v0 := law 0 (-12) le_rfl (by norm_num) lj hj
    rw [if_pos rfl] at v0
    have zero' := (low_point m 0 h0 h1 (le_refl _)).2
    have non : (val l (i.h-z+ -12,0):ℝ) / money ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast zero') mpos.le
    exact v0.trans (add_le_add_left non _)
  have h : y-i.h ≤ 13 := by have := normal (y,s) rfl; dsimp only at this;omega
  rw [G,lift,raw01,show shiftAtm01 (-i.h) (some (y,s)) = some (y-i.h,s)
    by simp [shiftAtm01,sub_eq_neg_add]]
  by_cases low : y-i.h ≤ -12
  · have v0 := law s (-12) le_rfl (by norm_num) lj hj
    rw [if_pos rfl] at v0
    have e : table01 (cls i) (some (y-i.h,s)) = table01 (cls i) (some (-12,s)) := by
      rw [table01,if_pos (by omega),table01,if_pos (by decide)]
    have h2 : alpha i (some (y,s)) = Gain.weight (cls i) (-12,s) := by
      simp only [alpha,Gain.weight,Gain.gain,if_neg (show ¬ y-i.h ≥ 13 by omega),
        show (y-i.h+12).toNat = 0 by omega]
      rfl
    rw [e,h2,residual]
    refine v0.trans (add_le_add_left (div_le_div_of_nonneg_right ?_ mpos.le) _)
    exact_mod_cast (low_point m s h0 h1 (show y-z ≤ i.h-z+ -12 by omega)).1
  have v0 := law s (y-i.h) (by omega) h lj hj
  rw [if_neg (by omega),show i.h-z+(y-i.h)=y-z by omega] at v0
  exact v0

end EdenQuad.Propagate
#print axioms EdenQuad.Propagate.grid_estimate
#print axioms EdenQuad.Propagate.local_estimate
