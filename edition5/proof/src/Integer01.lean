import Inc01
import Current01

/-! Integer open-wall prices and their exact interpretation over the reals. -/
namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

def fd01 : ℤ := (den01 : ℤ) * 10^52
def cd01 : ℤ := fd01 * den01

def edgeInt01 (i : ℤ) (a b : Atm) : ℤ :=
  2 * 10^26 * incInt01 i (i+1) a b + 2 * 10^26 * correction01 i a b -
    score01 (raw01 i b) (fun p ↦ fluxInt01 a (some p)) -
    score01 (raw01 i a) (fun p ↦ fluxInt01 b (some p))

/-- Accumulate every arrow, including when several arrows give the same height. -/
def jumpAux01 (i : ℤ) (a b : Atm) : ℕ → ℤ
  | 0 => 0
  | n+1 => jumpAux01 i a b n + incInt01 i (i+n+1) a b

def jumpSum01 (i j : ℤ) (a b : Atm) : ℤ :=
  jumpAux01 i a b (j-i).toNat

theorem jumpAux01_eq (i : ℤ) (a b : Atm) (n : ℕ) :
    jumpAux01 i a b n = ∑ k ∈ Ioc i (i+n), incInt01 i k a b := by
  induction n with
  | zero => simp [jumpAux01]
  | succ n ih =>
    have h : Ioc i (i+((n+1 : ℕ) : ℤ)) = insert (i+n+1) (Ioc i (i+n)) := by
      ext z
      simp only [mem_insert, mem_Ioc]
      omega
    rw [jumpAux01, ih, h, sum_insert (by rw [mem_Ioc]; omega), add_comm]

theorem jumpSum01_eq (i j : ℤ) (a b : Atm) :
    jumpSum01 i j a b = ∑ k ∈ Ioc i j, incInt01 i k a b := by
  by_cases h : i ≤ j
  · rw [jumpSum01, jumpAux01_eq, show i+((j-i).toNat : ℤ) = j by omega]
  · rw [jumpSum01, show (j-i).toNat = 0 by omega, jumpAux01,
      Ioc_eq_empty (by omega : ¬ i < j), sum_empty]

def partInt01 (i j : ℤ) (a b : Atm) : ℤ :=
  score01 (raw01 j b) (fun p ↦ edgeInt01 i a (some p) +
    4 * 10^26 * jumpSum01 i j a (some p))

def contactInt01 (i j : ℤ) (a b : Atm) : ℤ :=
  partInt01 i j a b + partInt01 j i b a

theorem fd01_eq : fd01 = 2 * 10^104 := by decide +kernel
theorem cd01_eq : cd01 = 4 * 10^156 := by decide +kernel
theorem fd01_pos : (0 : ℝ) < fd01 := by norm_num [fd01_eq]
theorem cd01_pos : (0 : ℝ) < cd01 := by norm_num [cd01_eq]

/-- Applying an integer row of weights introduces a single factor den01. -/
theorem act_scaled01 (r : Row01) (f : Atm → ℝ) (z : Pt → ℤ) (d : ℤ)
    (h : ∀ p, f (some p) * (d : ℝ) = z p) :
    act (weights01 r) f * ((d : ℝ) * den01) = (score01 r z : ℝ) := by
  rw [← mul_assoc, mul_comm _ (d : ℝ), ← Mixture.act_mul]
  exact act_weights01 r z _ fun p ↦ (mul_comm _ _).trans (h p)

theorem inc_fd01 (i k : ℤ) (a b : Atm) :
    inc g01 join01 i k a b * (fd01 : ℝ) = 10^26 * (incInt01 i k a b : ℝ) := by
  have d : (fd01 : ℝ) = ((den01 : ℝ) * joinDen01) * 10^26 := by
    norm_num [fd01, joinDen01, den01_eq]
  rw [inc01_eq, d, ← mul_assoc, div_mul_cancel₀ _ (mul_ne_zero den01_real_pos.ne'
    joinDen01_ne), mul_comm]

theorem correction_fd01 (i : ℤ) (a b : Atm) :
    s01 i a b * (fd01 : ℝ) = 2 * 10^26 * (correction01 i a b : ℝ) := by
  have d : (fd01 : ℝ) = 10^78 * (2 * 10^26) := by norm_num [fd01_eq]
  rw [s01, d, ← mul_assoc, div_mul_cancel₀ _ (by norm_num : (10 : ℝ)^78 ≠ 0), mul_comm]

theorem flux_fd01 (i : ℤ) (a b : Atm) :
    act (g01 i b) (j01 a) * (fd01 : ℝ) =
      (score01 (raw01 i b) (fun p ↦ fluxInt01 a (some p)) : ℝ) := by
  have d : (fd01 : ℝ) = ((10^52 : ℤ) : ℝ) * den01 := by
    norm_num [fd01, den01_eq]
  rw [d]
  refine act_scaled01 (raw01 i b) (j01 a) _ (10^52) ?_
  intro p
  rw [j01, Int.cast_pow, Int.cast_ofNat, div_mul_cancel₀ _ (by norm_num : (10 : ℝ)^52 ≠ 0)]

theorem edge01_eq (i : ℤ) (a b : Atm) :
    edge01 i a b = (edgeInt01 i a b : ℝ) / fd01 := by
  apply (eq_div_iff fd01_pos.ne').2
  rw [edge01, sub_mul, add_mul, add_mul, mul_assoc 2, inc_fd01, correction_fd01,
    flux_fd01, flux_fd01]
  simp only [edgeInt01, Int.cast_sub, Int.cast_add, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
  ring

theorem part01_eq (i j : ℤ) (a b : Atm) :
    part g01 join01 edge01 i j a b = (partInt01 i j a b : ℝ) / cd01 := by
  apply (eq_div_iff cd01_pos.ne').2
  rw [part, cd01, Int.cast_mul, Int.cast_natCast, partInt01]
  refine act_scaled01 (raw01 j b) _ _ fd01 ?_
  intro p
  rw [add_mul, mul_assoc 4, Finset.sum_mul, edge01_eq, div_mul_cancel₀ _ fd01_pos.ne']
  simp only [jumpSum01_eq, inc_fd01, ← Finset.mul_sum, Int.cast_add, Int.cast_mul, Int.cast_pow,
    Int.cast_ofNat, Int.cast_sum]
  ring

theorem contact01_eq (i j : ℤ) (a b : Atm) :
    contact g01 join01 edge01 i j a b = (contactInt01 i j a b : ℝ) / cd01 := by
  rw [contact, part01_eq, part01_eq, contactInt01, Int.cast_add, add_div]

end EdenForty

#check EdenForty.edge01_eq
#check EdenForty.contact01_eq
#print axioms EdenForty.fd01_eq
#print axioms EdenForty.cd01_eq
#print axioms EdenForty.jumpSum01_eq
#print axioms EdenForty.edge01_eq
#print axioms EdenForty.part01_eq
#print axioms EdenForty.contact01_eq
