import Q7TCurrent
import Q7Local

/-! Integer open-wall prices and their exact interpretation over the reals. -/
namespace EdenQuad.Paid
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

def raw (i : Row) : Atm → Row01 := raw01 (cls i) i.h

theorem floor_support : SupportFloor G := by
  intro i _ a u hu _
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hu
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hv
  have hh := Join.minimum (cls i) (shiftAtm01 (-i.h) a) q hq
  change i.h-2 ≤ i.h + q.2.1
  omega

def incInt01 (i k : Row) (a b : Atm) : ℤ :=
  score01 (raw k b) (fun p ↦ joinInt01 a (some p)) -
  score01 (raw i b) (fun p ↦ joinInt01 a (some p))

theorem inc01_eq (i k : Row) (a b : Atm) :
    inc G join01 i k a b = (incInt01 i k a b : ℝ) / ((den01 : ℝ) * joinDen01) := by
  apply (eq_div_iff (mul_ne_zero den01_real_pos.ne' joinDen01_ne)).2
  unfold inc G lift incInt01 raw
  rw [mul_comm (den01 : ℝ), ← mul_assoc, sub_mul, sub_mul, act_join01, act_join01,
    Int.cast_sub]

def fd01 : ℤ := (den01 : ℤ) * 10^52
def cd01 : ℤ := fd01 * den01

def edgeInt01 (i : Row) (a b : Atm) : ℤ :=
  2 * 10^26 * incInt01 i (east i) a b + 2 * 10^26 * correction01 i a b -
    score01 (raw i b) (fun p ↦ fluxInt01 a (some p)) -
    score01 (raw i a) (fun p ↦ fluxInt01 b (some p))

def repair1 (i j : Row) : ℤ :=
  if i.m = 1 ∧ j.h+1 < i.h then 3
  else if i.m = 2 ∧ j.h+1 < i.h then (if j.h+2 < i.h then 2 else 3)
  else if i.m = 3 ∧ j.h+2 < i.h then 3 else 0

def repair2 (i j : Row) : ℤ :=
  if i.m = 2 ∧ j.h+2 < i.h then 2 else 0

def hit (i j : Row) (a b : Atm) (x : ℤ) : ℤ :=
  if j.owns x then incInt01 i (rise i x) a b else 0

def jumps (i j : Row) (a b : Atm) : ℕ → ℤ
  | 0 => 0
  | n+1 => jumps i j a b n + hit i j a b (i.h+n+1)

def jumpSum01 (i j : Row) (a b : Atm) : ℤ :=
  jumps i j a b (j.h - i.h).toNat +
    repair1 i j * incInt01 i (repaired i) a b +
    repair2 i j * incInt01 i ⟨i.h,1⟩ a b

theorem jump_eq (i j : Row) (a b : Atm) (n : ℕ) :
    jumps i j a b n = ∑ x ∈ Ioc i.h (i.h+n), hit i j a b x := by
  induction n with
  | zero => simp [jumps]
  | succ n ih =>
    have h : Ioc i.h (i.h+((n+1 : ℕ) : ℤ)) = insert (i.h+n+1) (Ioc i.h (i.h+n)) := by
      ext z
      simp only [mem_insert,mem_Ioc]
      omega
    rw [jumps,ih,h,sum_insert (by rw [mem_Ioc]; omega),add_comm]

theorem range_eq (i j : Row) (a b : Atm) :
    jumps i j a b (j.h-i.h).toNat = ∑ x ∈ Ioc i.h j.h, hit i j a b x := by
  by_cases h : i.h ≤ j.h
  · rw [jump_eq,show i.h+((j.h-i.h).toNat:ℤ) = j.h by omega]
  · rw [show (j.h-i.h).toNat = 0 by omega,jumps,Ioc_eq_empty (by omega : ¬ i.h < j.h),sum_empty]

def partInt01 (i j : Row) (a b : Atm) : ℤ :=
  score01 (raw j b) (fun p ↦ edgeInt01 i a (some p) +
    4 * 10^26 * jumpSum01 i j a (some p))

def contactInt01 (i j : Row) (a b : Atm) : ℤ :=
  partInt01 i j a b + partInt01 j i b a

theorem fd01_eq : fd01 = 2 * 10^104 := by decide +kernel
theorem cd01_eq : cd01 = 4 * 10^156 := by decide +kernel
theorem fd01_pos : (0 : ℝ) < fd01 := by norm_num [fd01_eq]
theorem cd01_pos : (0 : ℝ) < cd01 := by norm_num [cd01_eq]

/-- Applying an integer row of weights introduces a single factor den01. -/
theorem act_scaled01 (r : Row01) (f : Atm → ℝ) (z : Pt → ℤ) (d : ℤ)
    (h : ∀ p, f (some p) * (d : ℝ) = z p) :
    act (weights01 r) f * ((d : ℝ) * den01) = (score01 r z : ℝ) := by
  rw [← mul_assoc, mul_comm _ (d : ℝ), ← act_mul]
  exact act_weights01 r z _ fun p ↦ (mul_comm _ _).trans (h p)

theorem inc_fd01 (i k : Row) (a b : Atm) :
    inc G join01 i k a b * (fd01 : ℝ) = 10^26 * (incInt01 i k a b : ℝ) := by
  have d : (fd01 : ℝ) = ((den01 : ℝ) * joinDen01) * 10^26 := by
    norm_num [fd01, joinDen01, den01_eq]
  rw [inc01_eq, d, ← mul_assoc, div_mul_cancel₀ _ (mul_ne_zero den01_real_pos.ne'
    joinDen01_ne), mul_comm]

theorem correction_fd01 (i : Row) (a b : Atm) :
    s01 i a b * (fd01 : ℝ) = 2 * 10^26 * (correction01 i a b : ℝ) := by
  have d : (fd01 : ℝ) = 10^78 * (2 * 10^26) := by norm_num [fd01_eq]
  rw [s01, d, ← mul_assoc, div_mul_cancel₀ _ (by norm_num : (10 : ℝ)^78 ≠ 0), mul_comm]

theorem flux_fd01 (i : Row) (a b : Atm) :
    act (G i b) (j01 a) * (fd01 : ℝ) =
      (score01 (raw i b) (fun p ↦ fluxInt01 a (some p)) : ℝ) := by
  have d : (fd01 : ℝ) = ((10^52 : ℤ) : ℝ) * den01 := by
    norm_num [fd01, den01_eq]
  rw [d]
  refine act_scaled01 (raw i b) (j01 a) _ (10^52) ?_
  intro p
  rw [j01, Int.cast_pow, Int.cast_ofNat, div_mul_cancel₀ _ (by norm_num : (10 : ℝ)^52 ≠ 0)]

theorem edge01_eq (i : Row) (a b : Atm) :
    edge01 i a b = (edgeInt01 i a b : ℝ) / fd01 := by
  apply (eq_div_iff fd01_pos.ne').2
  rw [edge01, sub_mul, add_mul, add_mul, mul_assoc 2, inc_fd01, correction_fd01,
    flux_fd01, flux_fd01]
  simp only [edgeInt01, Int.cast_sub, Int.cast_add, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
  ring

theorem jump_fd01 (i j : Row) (a b : Atm) :
    vertical i j (fun k ↦ inc G join01 i k a b) * (fd01:ℝ) =
    10^26 * (jumpSum01 i j a b : ℝ) := by
  have p : frontPay i j = (repair1 i j : ℝ) := by simp [frontPay,repair1]
  have q : backPay i j = (repair2 i j : ℝ) := by simp [backPay,repair2]
  have hh : (∑ x ∈ Ioc i.h j.h,
       if j.owns x then inc G join01 i (rise i x) a b else 0) * (fd01:ℝ) =
       10^26 * (jumps i j a b (j.h-i.h).toNat : ℝ) := by
    rw [range_eq,Finset.sum_mul,Int.cast_sum,Finset.mul_sum]
    refine sum_congr rfl fun x _ ↦ ?_
    by_cases h : j.owns x
    · rw [if_pos h,hit,if_pos h,inc_fd01]
    · rw [if_neg h,hit,if_neg h,Int.cast_zero,zero_mul,mul_zero]
  rw [vertical,add_mul,add_mul,hh,mul_assoc,mul_assoc (backPay i j),inc_fd01,inc_fd01,
    p,q,jumpSum01,Int.cast_add,Int.cast_add,Int.cast_mul,Int.cast_mul]
  ring

theorem part01_eq (i j : Row) (a b : Atm) :
    part G join01 edge01 i j a b = (partInt01 i j a b : ℝ) / cd01 := by
  apply (eq_div_iff cd01_pos.ne').2
  rw [part, cd01, Int.cast_mul, Int.cast_natCast, partInt01]
  refine act_scaled01 (raw j b) _ _ fd01 ?_
  intro p
  rw [add_mul, mul_assoc 4, jump_fd01, edge01_eq, div_mul_cancel₀ _ fd01_pos.ne']
  simp only [Int.cast_add, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
  ring

theorem contact01_eq (i j : Row) (a b : Atm) :
    contact G join01 edge01 i j a b = (contactInt01 i j a b : ℝ) / cd01 := by
  rw [contact, part01_eq, part01_eq, contactInt01, Int.cast_add, add_div]

end EdenQuad.Paid

#check EdenQuad.Paid.edge01_eq
#check EdenQuad.Paid.contact01_eq
#print axioms EdenQuad.Paid.fd01_eq
#print axioms EdenQuad.Paid.cd01_eq
#print axioms EdenQuad.Paid.jump_fd01
#print axioms EdenQuad.Paid.edge01_eq
#print axioms EdenQuad.Paid.part01_eq
#print axioms EdenQuad.Paid.contact01_eq

#print axioms EdenQuad.Paid.floor_support
