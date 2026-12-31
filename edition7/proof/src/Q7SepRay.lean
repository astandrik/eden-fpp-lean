import Q7SepCap

/-! The selection weights need only be nonnegative. The witness may overlap or leave a row unselected. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

def chargeI (i j : Row) (t : ℕ) (z : ℤ) :=
  bill (gate t z) i j (pin t z)

def chargeH (t : ℕ) (z : ℤ) := level (gate t z) (pin t z)

def project (d m n i t : ℕ) (z : ℤ) :=
  push t z (extend 0 (C d m n i))

structure Ray where
  col : ℕ → ℤ
  alpha : ℤ
  delta : ℤ
  select : ℕ → ℤ → ℤ

def mix (rs : List Ray) (t : ℕ) (z : ℤ) (f : Ray → ℤ) : ℤ :=
  (rs.map fun r ↦ r.select t z * f r).sum

def onLeft (d m n t : ℕ) (z : ℤ) (r : Ray) : Prop :=
  push t z (extend d r.col) ≤ chargeH t z * r.alpha +
    chargeI (left d m) (right n) t z * r.delta

structure onRight (d m n : ℕ) (rs : List Ray) (t : ℕ) (z : ℤ) : Prop where
  pos : ∀ r ∈ rs, 0 ≤ r.select t z
  amt : mix rs t z Ray.alpha ≤ chargeI (right n) (left d m) t z
  cost : mix rs t z Ray.delta ≤ chargeH t z
  col : ∀ i < cols d, project d m n i t z ≤ K * (E + mix rs t z (fun r ↦ r.col i))

structure Rectangle (d m n : ℕ) (group : Bool) (rs : List Ray) : Prop where
  near : ∀ t < 416, ∀ z, admiss (left d m) (must (left d m) (right n) (!group)) t z →
    ∀ r ∈ rs, onLeft d m n t z r
  far : ∀ u < 416, ∀ w, admiss (right n) (must (right n) (left d m) group) u w →
    onRight d m n rs u w

def Covered (d m n : ℕ) :=
  ∀ g : Bool, chosen d m n g → ∃ rs, Rectangle d m n g rs

theorem score_add (r : Row01) (f g : Pt → ℤ) :
    score01 r (fun p ↦ f p + g p) = score01 r f + score01 r g := by
  induction r with
  | nil => simp [score01]
  | cons p r ih =>
    rw [score01,ih,score01,score01]
    ring

theorem push_add (t : ℕ) (z : ℤ) (f g : Pt → ℤ) :
    push t z (fun p ↦ f p + g p) = push t z f + push t z g := score_add _ _ _

theorem push_mul (t : ℕ) (z : ℤ) (c : ℤ) (f : Pt → ℤ) :
    push t z (fun p ↦ c * f p) = c * push t z f := by
  unfold push cost
  simp only [mul_comm c,Join.score_mul]

theorem push_one (t : ℕ) (z : ℤ) : push t z (fun _ ↦ E) ≤ K * E :=
  (cost_constant t _).le.trans (mul_le_mul_of_nonneg_right (rounded_mass _) (by decide))

theorem push_zero (t : ℕ) (z : ℤ) : push t z (fun _ ↦ 0) = 0 := cost_zero t

theorem push_mono {t : ℕ} {z : ℤ} {f g : Pt → ℤ}
    (h : ∀ a, f a ≤ g a) : push t z f ≤ push t z g :=
  cost_mono _ fun _ _ ↦ h _

theorem mix_cons (r : Ray) (rs : List Ray) (u : ℕ) (w : ℤ) (f : Ray → ℤ) :
    mix (r::rs) u w f = r.select u w * f r + mix rs u w f := by simp [mix]

theorem combine {d m n t u : ℕ} {z w : ℤ} (rs : List Ray)
    (p : ∀ r ∈ rs, 0 ≤ r.select u w)
    (h : ∀ r ∈ rs, onLeft d m n t z r) :
    push t z (fun x ↦ mix rs u w (fun r ↦ extend d r.col x)) ≤
      chargeH t z * mix rs u w Ray.alpha +
      chargeI (left d m) (right n) t z * mix rs u w Ray.delta := by
  induction rs with
  | nil => simpa [mix] using (push_zero t z).le
  | cons r rs ih =>
    simp only [mix_cons,push_add,push_mul]
    have a := mul_le_mul_of_nonneg_left (show push t z (extend d r.col) ≤ _ from
      h r (List.mem_cons_self ..)) (p r (List.mem_cons_self ..))
    have b := ih (fun x hx ↦ p x (List.mem_cons_of_mem _ hx))
      (fun x hx ↦ h x (List.mem_cons_of_mem _ hx))
    linarith only [a,b]

theorem overhead {d m n u : ℕ} {w : ℤ} {rs : List Ray} (h : onRight d m n rs u w) (p : Pt) :
    push u w (entry d m n p) ≤
      K * (E + mix rs u w (fun r ↦ extend d r.col p)) := by
  unfold entry
  by_cases hi : 40 ≤ p.1
  · have zero : mix rs u w (fun _ ↦ 0) = 0 := by
      clear h
      induction rs with
      | nil => simp [mix]
      | cons x xs ih =>
        rw [mix_cons,mul_zero,zero_add]
        exact ih
    simp only [extend,if_pos hi,push_zero,zero,add_zero]
    exact mul_nonneg Kp.le (by decide)
  simp only [extend,if_neg hi]
  exact h.col _ (col_lt (lt_of_not_ge hi))

theorem signs {d m n t u : ℕ} {z w : ℤ} {rs : List Ray}
    (ht : t < 416) (hu : u < 416) (h : ∀ r ∈ rs, onLeft d m n t z r)
    (k : onRight d m n rs u w) :
    Sign (left d m) (right n) (gate t z) (gate u w) (pin t z) (pin u w) (entry d m n) := by
  unfold Sign
  simp only [mass_pin ht,mass_pin hu]
  refine (push_mono (t := t) (z := z) (overhead k)).trans ?_
  rw [push_mul,push_add]
  have z1 : 0 ≤ chargeH t z := (level_bound _ _).1
  have z2 : 0 ≤ chargeI (left d m) (right n) t z := (bill_bound _ _ _ _).1
  have b := (combine rs k.pos h).trans
    (add_le_add (mul_le_mul_of_nonneg_left k.amt z1) (mul_le_mul_of_nonneg_left k.cost z2))
  exact (mul_le_mul_of_nonneg_left (add_le_add (push_one t z) b) Kp.le).trans
    (by unfold chargeH chargeI; apply le_of_eq; ring)

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.combine
#print axioms EdenQuad.GridFee.signs
