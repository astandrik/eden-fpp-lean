import Q7LagRead
import Q7LagMove
import Q7ClipSupport

/-! Extend the finite lag inequalities to all input heights. The free law is
independent of a leader more than twelve units below its input. -/
noncomputable section
namespace EdenQuad.Propagate
open Paid Gain Cash
set_option autoImplicit false
set_option maxHeartbeats 5000000

variable {t : ℕ} {a b : Tape}

theorem stop (s : Safe t a) (h : ℤ) (i : Row) (v : Atm)
    (far : h+14+9*(t:ℤ) < i.h) :
    act (G i v) (residual a h) = 0 := by
  refine (act_congr (G i v) (g:=fun _ ↦ 0) ?_).trans (act_const growth i v 0)
  intro p hp
  have q := Clip.min_level i v p hp
  exact vanish s h p.2 (Or.inr (by unfold radius;omega))

theorem bottom (s : Step t a b) (h : ℤ) (i : Row) (v : Atm)
    (li : i.h<h-16) (lv : ∀ p, v=some p → p.1<h-3) :
    act (G i v) (residual a h) = 0 ∧ residual b h v = 0 := by
  constructor
  · refine (act_congr (G i v) (g:=fun _ ↦ 0) ?_).trans (act_const growth i v 0)
    intro p hp
    apply vanish s.first
    rcases v with _|⟨y,r⟩
    · rw [← Clip.G_low i (i.h-12) 0 le_rfl] at hp
      have := Clip.upper_support i _ _ p hp
      omega
    · have ly : y<h-3 := lv _ rfl
      have := Clip.upper_support i _ _ p hp
      omega
  · rcases v with _|p
    · rfl
    exact vanish s.second _ _ (Or.inl (by have := lv p rfl;omega))

theorem high (ht : t<55) (s : Step t a b) (h : ℤ) (i : Row) (y : ℤ) (r : Fin 4)
    (hi : i.h+13 < y) (lo : h-3 ≤ y) :
    act (G i (some (y,r))) (residual a h) ≤ residual b h (some (y,r)) := by
  by_cases top : h + (radius t:ℤ) + 15 < y
  · have z : act (G i (some (y,r))) (residual a h) = 0 := by
      refine (act_congr (G i (some (y,r))) (g:=fun _ ↦ 0) ?_).trans
        (act_const growth i _ 0)
      intro p hp
      have := Clip.high_level i y r (by omega) p hp
      exact vanish s.first h _ (by omega)
    rw [z,vanish s.second h _ (Or.inr (by unfold radius at *;dsimp only; omega))]
  let j : Row := ⟨y-13,i.m⟩
  have q := local_estimate ht s j h (by simp only [j];omega) (by simp only [j];omega)
    (some (y,r)) (by rintro _ e;cases e;simp [j])
  have eql : G i (some (y,r)) = G j (some (y,r)) := by
    rw [Clip.G_high i _ _ (by omega),Clip.G_high j _ _ (by simp only [j];omega)]
  have nil : alpha j (some (y,r)) = 0 := by
    simp [alpha,Gain.weight,Gain.gain,j]
  rw [nil,mul_zero,add_zero] at q
  rw [eql]
  exact q

theorem horizon {h : ℤ} {i : Row} (lo : -16 ≤ i.h-h)
    (hi : i.h-h ≤ (radius t:ℤ)+2) (x : Atm) :
    near t h x * rho^(radius t+18) ≤ height i x := by
  rcases x with _|⟨y,r⟩
  · simp [near,height]
  rw [near,profile,height,decay,← pow_add]
  exact pow_le_pow_of_le_one small.1.le small.2.le (by unfold dist radius at *;omega)

theorem advance (ht : t<55) (s : Step t a b) (h : ℤ) (i : Row) (x y : Atm)
    (hi : i.h ≤ h+14+9*(t:ℤ)) :
    near t h x * (act (G i y) (residual a h) - residual b h y) ≤
      rho^(t+1)*(1/50000:ℝ)*charge i x y := by
  have pos : 0 ≤ rho^(t+1)*(1/50000:ℝ) :=
    mul_nonneg (pow_nonneg small.1.le _) (by norm_num)
  have free : act (G i y) (residual a h) ≤ residual b h y →
      near t h x * (act (G i y) (residual a h) - residual b h y) ≤
        rho^(t+1)*(1/50000:ℝ)*charge i x y := fun h0 ↦
    (mul_nonpos_of_nonneg_of_nonpos (near_nonneg _ _ _) (sub_nonpos.mpr h0)).trans
      (mul_nonneg pos (charge_nonneg i x y))
  by_cases lh : i.h<h-16
  · by_cases low : ∀ p, y=some p → p.1<h-3
    · obtain ⟨k,l⟩ := bottom s h i y lh low
      exact free (k.trans l.symm).le
    push Not at low
    obtain ⟨⟨z,r⟩,e,lv⟩ := low
    subst y
    exact free (high ht s h i z r (by dsimp only at lv; omega) lv)
  by_cases normal : ∀ p, y=some p → p.1 ≤ i.h+13
  · have up : i.h-h ≤ (radius t:ℤ)+2 := by unfold radius;omega
    have e := local_estimate ht s i h (by omega) up y normal
    have m := mul_le_mul_of_nonneg_left (sub_le_iff_le_add'.mpr e) (near_nonneg t h x)
    have low := mul_le_mul_of_nonneg_right (horizon (by omega : -16 ≤ i.h-h) up x)
      (Gain.nonneg i y)
    refine m.trans ?_
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (low.trans (income i x y)) pos)
    rw [coefficient,discount,show t+1+radius t+18 = (t+1)+(radius t+18) by omega,pow_add]
    exact le_of_eq (by ring)
  push Not at normal
  obtain ⟨⟨z,r⟩,e,lv⟩ := normal
  subst y
  exact free (high ht s h i z r lv (by dsimp only at lv;omega))

end EdenQuad.Propagate
#print axioms EdenQuad.Propagate.stop
#print axioms EdenQuad.Propagate.advance
