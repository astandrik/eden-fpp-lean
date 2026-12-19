import SepDefect

/-! The two projection errors are one-sided, even when an entry is negative. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

def mass (l : Row) (p : Pt) (u : Pt → ℤ) :=
  push (key l p.1 p.2) (max p.1 l.h) u

theorem mass_bound (l : Row) (p : Pt) (u : Pt → ℤ) {m : ℤ}
    (hm : 0 ≤ m) (h : ∀ q, |u q| ≤ m) : |mass l p u| ≤ K*m :=
  costBound _ hm fun _ _ ↦ h _

theorem app_upper (l : Row) (p : Pt) (f : Atm → ℝ) (u : Pt → ℤ) {m : ℤ}
    (hm : 0 ≤ m) (h : ∀ q, u q ≤ m) (v : ∀ q, f (some q) ≤ (u q:ℝ)) :
    ap l (some p) f * K ≤ (mass l p u:ℝ) + 29 * (m:ℝ) := by
  have a : ap l (some p) f ≤ ap l (some p) (fun x ↦ x.elim 0 (fun q ↦ (u q:ℝ))) :=
    act_mono _ (growth.positive _ _) v
  refine (mul_le_mul_of_nonneg_right a kpos.le).trans ?_
  rw [ap_eq]
  exact upper29 _ _ hm fun _ _ ↦ h _

theorem projected (l r : Row) (p q : Pt) (f : Two) (u : Pt → Pt → ℤ)
    (h : ∀ a b, |u a b| ≤ M) (v : ∀ a b, f (some a) (some b) * A ≤ (u a b:ℝ)) :
    ap l (some p) (fun a ↦ ap r (some q) (f a)) * A * K^2 ≤
      (mass l p (fun a ↦ mass r q (u a)):ℝ) + 58 * M * K := by
  have a : ∀ x, ap r (some q) (f (some x)) * A * K + -(29 * (M:ℝ)) ≤
      (mass r q (u x):ℝ) := by
    intro x
    have w := app_upper r q (fun y ↦ f (some x) y * A) (u x) Mp.le
        (fun y ↦ (abs_le.mp (h x y)).2) (v x)
    rw [Gain.times] at w
    linarith only [w]
  have z := app_upper l p (fun x ↦ ap r (some q) (f x) * A * K + -(29 * (M:ℝ)))
    (fun x ↦ mass r q (u x)) (mul_nonneg Kp.le Mp.le)
    (fun x ↦ (abs_le.mp (mass_bound _ _ _ Mp.le (h x))).2) a
  rw [Gain.add,Gain.const,Gain.times,Gain.times,Int.cast_mul] at z
  linarith only [z]

theorem fees_fit : E + (58:ℝ)*M/K + 6*A*fee*beta ≤ A * eps := by
  norm_num [E,K,M,A,fee,beta,eps]

theorem level_bound (l : Row) (p : Pt) :
    0 ≤ level l p ∧ (level l p:ℝ) ≤ K * rho^cover (max p.1 l.h) p.1 :=
  rad_bound _

theorem joint (l i j r : Row) (p q : Pt) :
    (level l p:ℝ) * bill r j i q ≤
    (K:ℝ) * A * fee * (rho^cover (max p.1 l.h) p.1 * total r j i (some q)) := by
  have g := bill_bound r j i q
  have b := level_bound l p
  exact (mul_le_mul b.2 g.2 (by exact_mod_cast g.1) (le_trans (by exact_mod_cast b.1) b.2)).trans
    (by apply le_of_eq; ring)

def Sign (i j l r : Row) (p q : Pt) (u : Pt → Pt → ℤ) : Prop :=
  mass l p (fun a ↦ mass r q (u a)) ≤
    E * K^2 + K * (level l p * bill r j i q + level r q * bill l i j p)

theorem lift_sign (i j l r : Row) (hi : i.h ≤ 0) (hj : j.h ≤ 0)
    (p q : Pt) (u : Pt → Pt → ℤ)
    (h : ∀ a b, |u a b| ≤ M)
    (v : ∀ a b, contact G join01 edge01 i j (some a) (some b) * A ≤ (u a b:ℝ))
    (pass : Sign i j l r p q u) :
    pairValue G join01 edge01 i j (some l) (some r) (some p) (some q) ≤
      eps + fee * allowance G W i j (some l) (some r) (some p) (some q) := by
  have a := projected l r p q _ _ h v
  change pairValue G join01 edge01 i j (some l) (some r) (some p) (some q) * A * K^2 ≤ _ at a
  have t := Gain.split i j l r (some p) (some q)
    (Gain.affordable l i _ _ hi) (Gain.affordable r j _ _ hj)
  have v1 := mul_le_mul_of_nonneg_left t (mul_nonneg (mul_nonneg kpos.le apos.le)
    (by norm_num [fee] : 0 ≤ fee))
  have v2 := add_le_add (joint l i j r p q) (joint r j i l q p)
  have v3 := mul_le_mul_of_nonneg_left (show
      (level l p:ℝ) * bill r j i q + level r q * bill l i j p ≤
      K * A * fee * (allowance G W i j (some l) (some r) (some p) (some q) + 6*beta)
      from by linarith only [v1,v2]) kpos.le
  have v4 := mul_le_mul_of_nonneg_right fees_fit (sq_nonneg (K:ℝ))
  have v5 : ((58:ℝ)*M/K) * (K:ℝ)^2 = 58*M*K := by
    have kp := kpos.ne'
    field_simp
  unfold Sign at pass
  have v6 := (Int.cast_le (R := ℝ)).mpr pass
  push_cast at v6
  apply le_of_mul_le_mul_right _ (mul_pos apos (sq_pos_of_pos kpos))
  linarith only [a,v3,v4,v5,v6]

end EdenTri.GridFee
#print axioms EdenTri.GridFee.projected
#print axioms EdenTri.GridFee.lift_sign
