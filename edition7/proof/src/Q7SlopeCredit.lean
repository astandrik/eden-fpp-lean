import Q7ClipBend
import Q7Slope
import Q7GainMinor
import Q7ClipSupport

/-! Raising a low exterior input releases enough price to cover its signed
correction. A uniform remainder is available when a pivot row is needed. -/
noncomputable section
namespace EdenQuad.Slope
open Cash Paid Gain
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 6500000

def Earlier (a : Atm) (y : ℤ) (s : Fin 4) :=
  a=none ∨ ∃ x : ℤ, a=some (x,s) ∧ x<y

theorem close_bound (x y : ℤ) (k : ℕ)
    (h : y.natAbs ≤ x.natAbs+k) : decay x * rho^k ≤ decay y := by
  rw [decay,decay,← pow_add]
  exact pow_le_pow_of_le_one small.1.le small.2.le h

theorem last_step {a : Atm} {y : ℤ} {s : Fin 4} (early : Earlier a y s)
    (z : Pt) :
    W (some (y,s)) (some z) + decay (z.1-y)/1000 ≤ W a (some z) := by
  have h := lower s z.2 (z.1-y)
  rw [jump] at h
  have le : W (some (y-1,s)) (some z) ≤ W a (some z) := by
    rcases early with rfl|⟨x,rfl,lo⟩
    · exact ((profit false).bounds _ _).2
    exact before _ _ _ _ _ (by omega)
  refine le_trans ?_ le
  simp only [W,lookup,decay,show z.1-(y-1)=z.1-y+1 by omega]
  linarith only [h]

theorem first_step {x y : ℤ} (s : Fin 4) (early : x<y) (z : Pt) :
    W (some (y,s)) (some z) + decay (z.1-x)/2000 ≤ W (some (x,s)) (some z) := by
  have h := last_step (a:=some (x,s)) (y:=x+1) (s:=s) (Or.inr ⟨x,rfl,by omega⟩) z
  have d := close_bound (z.1-x) (z.1-(x+1)) 1 (by omega)
  rw [pow_one] at d
  have m : W (some (y,s)) (some z) ≤ W (some (x+1,s)) (some z) :=
    before _ _ _ _ _ (by omega)
  have r : decay (z.1-x) / 2000 ≤ decay (z.1-(x+1)) / 1000 := by
    unfold rho at d
    linarith only [d,dp0 (z.1-x)]
  exact (add_le_add m r).trans h

theorem deduction_limit (y : ℤ) :
    |deduction y| ≤ 1/20000000 := by
  unfold deduction cutAmt
  split_ifs <;> norm_num

theorem nonzero {i : Row} {p : Pt} (h : adjustment i (some p) ≠ 0) :
    i.h+6 ≤ p.1 ∧ p.1 ≤ i.h+12 := by
  simp only [adjustment,deduction,cutAmt] at h
  split_ifs at h <;> norm_num at h <;> omega

theorem correction_small (i : Row) (x : ℤ) (s : Fin 4) (u : Atm) (z : ℝ × Pt)
    (hz : z ∈ G i u) :
    |corr i (some (x,s)) u| ≤ decay (z.2.1-x)/1000000 := by
  have nn := div_nonneg (dp0 (z.2.1-x)) (by norm_num : (0:ℝ) ≤ 1000000)
  rcases u with _|p
  · simpa only [corr,adjustment,mul_zero,abs_zero] using nn
  by_cases e : adjustment i (some p) = 0
  · simpa only [corr,e,mul_zero,abs_zero] using nn
  have range := nonzero e
  have low := Clip.min_level i _ _ hz
  have high := Clip.upper_support i p.1 p.2 _ hz
  have d := close_bound (x-i.h) (z.2.1-x) 21 (by omega)
  have t : (1:ℝ)/20000000 ≤ rho^21 / 1000000 := by norm_num [rho]
  rw [corr,abs_mul,abs_of_nonneg (height_nonneg _ _)]
  refine (mul_le_mul_of_nonneg_left ((deduction_limit _).trans t) (dp0 (x-i.h))).trans ?_
  linarith only [d]

theorem joint {a : Atm} {y : ℤ} {s : Fin 4} (early : Earlier a y s)
    (i : Row) (u : Atm) (z : ℝ × Pt) (hz : z ∈ G i u) :
    W (some (y,s)) (some z.2) + corr i (some (y,s)) u + decay (z.2.1-y)/5000 ≤
      W a (some z.2) + corr i a u := by
  have last := last_step early z.2
  have u0 := (abs_le.mp (correction_small i y s u z hz)).2
  have w0 := dp0 (z.2.1-y)
  rcases early with e|⟨x,e,h⟩
  · subst a
    rw [show corr i none u = 0 by simp [corr,height]]
    linarith only [last,u0,w0]
  subst a
  have v := first_step s h z.2
  have v0 := (abs_le.mp (correction_small i x s u z hz)).1
  linarith only [last,u0,w0,v,v0,dp0 (z.2.1-x)]

theorem averaged {a : Atm} {y : ℤ} {s : Fin 4} (early : Earlier a y s)
    (i : Row) (u : Atm) (c : ℝ)
    (h : ∀ z ∈ G i u, c ≤ decay (z.2.1-y)/5000) :
    act (G i u) (W (some (y,s))) + corr i (some (y,s)) u + c ≤
      act (G i u) (W a) + corr i a u := by
  have e : act (G i u) (fun t ↦ W (some (y,s)) t + corr i (some (y,s)) u + c) ≤
      act (G i u) (fun t ↦ W a t + corr i a u) := by
    refine Clip.act_mono_live _ (growth.positive _ _) ?_
    intro z hz _
    exact (add_le_add le_rfl (h z hz)).trans (joint early i u z hz)
  simp only [act_add,act_const growth] at e
  exact e

theorem mono {a : Atm} {y : ℤ} {s : Fin 4} (early : Earlier a y s) (i : Row) (u : Atm) :
    act (G i u) (W (some (y,s))) + corr i (some (y,s)) u ≤
      act (G i u) (W a) + corr i a u := by
  simpa only [add_zero] using averaged early i u 0
    (fun p _ ↦ div_nonneg (dp0 _) (by norm_num))

theorem reserve {a : Atm} {s : Fin 4} (i : Row) (early : Earlier a (i.h-38) s)
    (u : Pt) (hu : i.h-18 ≤ u.1) :
    act (G i (some u)) (W (some (i.h-38,s))) + corr i (some (i.h-38,s)) (some u) +
        decay (u.1-(i.h-38))/20000 ≤
      act (G i (some u)) (W a) + corr i a (some u) := by
  refine averaged early _ _ _ ?_
  intro z hz
  have upper := Clip.upper_support i u.1 u.2 z hz
  have low := Clip.min_level i _ z hz
  have d := close_bound (u.1-(i.h-38)) (z.2.1-(i.h-38)) 27 (by omega)
  have h : (1:ℝ)/20000 ≤ rho^27/5000 := by norm_num [rho]
  linarith only [d,mul_le_mul_of_nonneg_left h (dp0 (u.1-(i.h-38)))]

end EdenQuad.Slope
#print axioms EdenQuad.Slope.mono
#print axioms EdenQuad.Slope.reserve
