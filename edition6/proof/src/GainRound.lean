import GainMinor

/-! Dyadic weights and the exact cost of replacing a row by floors. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 5000000

def K : ℤ := 2^60
def A : ℤ := 2^61
def M : ℤ := 2^61
def E : ℤ := 1024
def fee : ℝ := 1/4096
def eps : ℝ := 894213798957/140737488355328000000000000

theorem kpos : (0:ℝ) < K := by norm_num [K]
theorem apos : (0:ℝ) < A := by norm_num [A]
theorem mp : (0:ℝ) < M := by norm_num [M]

def floorN (x : ℕ) : ℕ := (2^60*x)/den01
def rounded (r : Row01) : Row01 := r.map fun x ↦ (floorN x.1,x.2)
def cost (t : ℕ) (f : Pt → ℤ) := score01 (rounded (prof t)) f
def prob (t : ℕ) (f : Pt → ℝ) : ℝ := act (weights01 (prof t)) (fun a ↦ a.elim 0 f)

theorem floor_bounds (x : ℕ) :
    (floorN x:ℝ) ≤ (x:ℝ)/den01 * K ∧ (x:ℝ)/den01 * K ≤ (floorN x:ℝ)+1 := by
  have a : floorN x * den01 ≤ 2^60*x := Nat.div_mul_le_self _ _
  have b : 2^60*x < (floorN x+1)*den01 :=
    (Nat.div_lt_iff_lt_mul den01_pos).mp (Nat.lt_succ_self _)
  rw [div_mul_eq_mul_div,le_div_iff₀ den01_real_pos,div_le_iff₀ den01_real_pos,K,Int.cast_pow,
    Int.cast_ofNat,mul_comm (x:ℝ)]
  exact ⟨by exact_mod_cast a,by exact_mod_cast b.le⟩

theorem coupon (u : Row01) (f : Pt → ℤ) (g : Pt → ℝ)
    (bound : ∀ a ∈ u, (f a.2:ℝ) ≤ g a.2 ∧ 0 ≤ g a.2) :
    (score01 (rounded u) f:ℝ) ≤
      act (weights01 u) (fun a ↦ a.elim 0 g) * K := by
  induction u with
  | nil => simp [score01,rounded,act,weights01]
  | cons v r ih =>
    have a := bound v (List.mem_cons_self ..)
    have b := ih (fun p hp ↦ bound p (List.mem_cons_of_mem _ hp))
    simp only [score01,rounded,act,weights01,List.map_cons,List.sum_cons,Option.elim_some,
      Int.cast_add,Int.cast_mul,Int.cast_natCast] at b ⊢
    rw [add_mul,mul_right_comm]
    exact add_le_add ((mul_le_mul_of_nonneg_left a.1 (Nat.cast_nonneg _)).trans
      (mul_le_mul_of_nonneg_right (floor_bounds v.1).1 a.2)) b

theorem cost_constant (t : ℕ) (q : ℤ) :
    cost t (fun _ ↦ q) = mass01 (rounded (prof t)) * q :=
  Join.score_const _ _

theorem rounded_mass (t : ℕ) : mass01 (rounded (prof t)) ≤ K := by
  have z := coupon (prof t) (fun _ ↦ 1) (fun _ ↦ 1)
    (fun _ _ ↦ ⟨by simp,zero_le_one⟩)
  have h : act (weights01 (prof t)) (fun a ↦ a.elim 0 (fun _ ↦ 1)) = 1 := by
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [act_weights01 _ (fun _ ↦ 1) _ (by simp),one_mul]
    rw [show score01 (prof t) (fun _ ↦ 1) = _ from unit_profile t]
    simp
  rw [h,one_mul] at z
  unfold mass01
  exact_mod_cast z

theorem mono_int (r : Row01) (f g : Pt → ℤ)
    (h : ∀ p ∈ r, f p.2 ≤ g p.2) : score01 r f ≤ score01 r g := by
  induction r with
  | nil => exact le_rfl
  | cons p r ih =>
    rw [score01,score01]
    exact add_le_add (mul_le_mul_of_nonneg_left (h p (List.mem_cons_self ..)) (Int.natCast_nonneg _))
      (ih fun x hx ↦ h x (List.mem_cons_of_mem _ hx))

theorem cost_mono (t : ℕ) {f g : Pt → ℤ}
    (h : ∀ p ∈ prof t, f p.2 ≤ g p.2) : cost t f ≤ cost t g := by
  apply mono_int
  intro p hp
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hp
  exact h v hv

theorem cost_zero (t : ℕ) : cost t (fun _ ↦ 0) = 0 := by rw [cost_constant,mul_zero]

theorem cost_nonneg (t : ℕ) {f : Pt → ℤ} (h : ∀ p ∈ prof t, 0 ≤ f p.2) :
    0 ≤ cost t f := (cost_zero t).symm.le.trans (cost_mono t h)

theorem weighted {t : ℕ} {f : Pt → ℤ} {g : Pt → ℝ}
    (h : ∀ v ∈ prof t, (f v.2:ℝ) ≤ g v.2 ∧ 0 ≤ g v.2) :
    (cost t f:ℝ) ≤ prob t g * K := coupon (prof t) f g h

theorem pos_mass (r : Row01) : 0 ≤ mass01 r := by
  induction r with
  | nil => exact le_rfl
  | cons p r ih =>
    rw [show mass01 (p::r) = p.1 + mass01 r by simp [mass01,score01]]
    exact add_nonneg (Int.natCast_nonneg _) ih

theorem costBound {t : ℕ} (f : Pt → ℤ) {m : ℤ}
    (size : 0 ≤ m) (h : ∀ p ∈ prof t, |f p.2| ≤ m) : |cost t f| ≤ K*m := by
  have l := cost_mono t (f := fun _ ↦ -m) (g := f) fun p hp ↦ (abs_le.mp (h p hp)).1
  have u := cost_mono t (f := f) (g := fun _ ↦ m) fun p hp ↦ (abs_le.mp (h p hp)).2
  rw [cost_constant,mul_neg] at l
  rw [cost_constant] at u
  exact (abs_le.mpr ⟨l,u⟩).trans (mul_le_mul_of_nonneg_right (rounded_mass _) size)

theorem rounded_error (u : Row01) (f : Pt → ℤ) (m : ℝ) (hm : 0 ≤ m)
    (bound : ∀ p ∈ u, (f p.2:ℝ) ≤ m) :
    act (weights01 u) (fun a ↦ a.elim 0 (fun p ↦ (f p:ℝ))) * K ≤
    (score01 (rounded u) f:ℝ) + u.length * m := by
  induction u with
  | nil => simp [score01,rounded,act,weights01]
  | cons v r ih =>
    have a := bound v (List.mem_cons_self ..)
    have b := ih (fun p hp ↦ bound p (List.mem_cons_of_mem _ hp))
    simp only [score01,rounded,act,weights01,List.map_cons,List.sum_cons,Option.elim_some,
      Int.cast_add,Int.cast_mul,Int.cast_natCast,List.length_cons,Nat.cast_add,Nat.cast_one] at b ⊢
    obtain ⟨l,h⟩ := floor_bounds v.1
    have e : 0 ≤ (v.1:ℝ)/den01*K - floorN v.1 := sub_nonneg.mpr l
    have g : (v.1:ℝ)/den01*K - floorN v.1 ≤ 1 := by linarith only [h]
    linarith only [b,mul_le_mul_of_nonneg_left a e,mul_le_mul_of_nonneg_right g hm]

theorem upper_num (t : ℕ) (f : Pt → ℤ) {m : ℤ} (hm : 0 ≤ m)
    (bound : ∀ p ∈ prof t, f p.2 ≤ m) :
    prob t (fun p ↦ (f p:ℝ)) * K ≤ (cost t f:ℝ) + 96 * (m:ℝ) := by
  have nonneg : (0:ℝ) ≤ m := by exact_mod_cast hm
  have h : ((prof t).length:ℝ) ≤ 96 := by exact_mod_cast (profile_bound t).1
  exact le_trans (rounded_error _ f _ nonneg (fun q hq ↦ by exact_mod_cast bound q hq))
    (add_le_add le_rfl (mul_le_mul_of_nonneg_right h nonneg))

end EdenTri.GridFee
#print axioms EdenTri.GridFee.costBound
#print axioms EdenTri.GridFee.upper_num
#print axioms EdenTri.GridFee.weighted
