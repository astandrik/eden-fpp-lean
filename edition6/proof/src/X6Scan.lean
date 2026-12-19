import X6Ray

/-! One rectangular family for all translated exterior inputs, including the blank
and the additional high codes. The artificial end is an equality of masses. -/
namespace Signed1184.Scan
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000
set_option exponentiation.threshold 2048

def code (n : ℕ) := if n = 0 then 0 else lid n
def slide (n : ℕ) := if n = 0 then 0 else if n < 13 then 42 + (n-1)/3 else (n-13)/828
def row (t k : ℕ) : ℤ := atomMass (13+t) k
def pad (d : ℕ) (f : Column) (k : ℕ) : ℤ :=
  if k-75 < nx d then f (k-75) else 0

theorem code_lt (n : ℕ) : code n < 828 := by
  unfold code
  split
  · decide
  · exact lid_lt n

theorem slide_lt {d n : ℕ} (hn : admissible d n) : slide n < 78+d := by
  unfold admissible at hn
  unfold slide
  split_ifs <;> omega

theorem slot_eq {n : ℕ} (hn : n ≠ 0) (k : ℕ) :
    slot n k = 3*slide n + k - 75 := by
  unfold slot location slide height
  simp only [hn,if_false]
  split <;> omega

theorem atom_eq {n : ℕ} (hn : n ≠ 0) (k : ℕ) : atomMass n k = row (code n) k := by
  have e : lid (13+code n) = lid n := by
    have u := code_lt n
    rw [lid,if_neg (by omega), show 13 + code n - 13 = code n by omega,Nat.mod_eq_of_lt u]
    simp [code,hn]
  simp only [row,atomMass,shape,threshold,mark,e]

theorem row_range (t k : ℕ) (hk : k < 78) : 0 ≤ row t k ∧ row t k ≤ M := by
  refine ⟨atomMass_nonneg _ _ hk,?_⟩
  rw [← atomMass_sum (13+t)]
  exact single_le_sum (f := atomMass (13+t)) (fun i hi ↦ atomMass_nonneg _ _ (mem_range.mp hi))
    (mem_range.mpr hk)

theorem row_edge (k : ℕ) (h₁ : 75 < k) (h₂ : k < 78) : row 0 k = 0 := by
  rcases show k = 76 ∨ k = 77 by omega with rfl | rfl <;> decide +kernel

theorem pairing (d n : ℕ) (f : Column) :
    (∑ i ∈ range (nx d), f i * weight d n i) =
      ∑ k ∈ range 78, row (code n) k * pad d f (3*slide n + k) := by
  by_cases hn : n = 0
  · subst n
    rw [blankPrice]
    have h : f 0 * M = ∑ k ∈ range 78, row 0 k * f 0 := by
      rw [← sum_mul, mul_comm]
      exact congrArg (· * f 0) (atomMass_sum 13).symm
    rw [h]
    change _ = ∑ k ∈ range 78, row 0 k * pad d f k
    refine sum_congr rfl fun k hk ↦ ?_
    by_cases he : k ≤ 75
    · simp [pad,Nat.sub_eq_zero_of_le he,show 0 < nx d by unfold nx; omega]
    · rw [row_edge k (by omega) (mem_range.mp hk),zero_mul,zero_mul]
  · rw [window hn]
    simp only [slot_eq hn,atom_eq hn,pad]

def unit : ℤ := 2^143
def low (t k : ℕ) : ℤ := row t k / unit
def high (t k : ℕ) : ℤ := (row t k + unit - 1) / unit
def pos (f : Column) (k : ℕ) := max (f k) 0
def neg (f : Column) (k : ℕ) := max (-f k) 0
def adjusted (d : ℕ) (f : Column) (t s : ℕ) : ℤ :=
  ∑ k ∈ range 78, (low t k * pad d (pos f) (3*s+k) -
    high t k * pad d (neg f) (3*s+k))

theorem unit_pos : 0 < unit := by decide +kernel
theorem rounded (t k : ℕ) (hk : k < 78) :
    0 ≤ low t k ∧ low t k ≤ high t k ∧ high t k < 2^50 ∧
      unit*low t k ≤ row t k ∧ row t k ≤ unit*high t k := by
  have h := row_range t k hk
  unfold low high unit M Arithmetic1184.b Arithmetic1184.D Arithmetic1184.stepUnit at *
  norm_num at *
  omega

theorem adjust_le (d n : ℕ) (f : Column) :
    unit * adjusted d f (code n) (slide n) ≤ ∑ i ∈ range (nx d), f i * weight d n i := by
  rw [pairing,adjusted,mul_sum]
  refine sum_le_sum fun k hk ↦ ?_
  have e := rounded (code n) k (mem_range.mp hk)
  unfold pad
  split
  · unfold pos neg
    rename_i key
    by_cases h : 0 ≤ f (3*slide n + k - 75)
    · rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h),mul_zero,sub_zero,← mul_assoc]
      exact mul_le_mul_of_nonneg_right e.2.2.2.1 h
    · have h0 := le_of_not_ge h
      rw [max_eq_right h0,max_eq_left (neg_nonneg.mpr h0),mul_zero,zero_sub,mul_neg,mul_neg,mul_neg,neg_neg,
        ← mul_assoc]
      exact mul_le_mul_of_nonpos_right e.2.2.2.2 h0
  · simp

theorem admissible_lower {d : ℕ} {f : Column}
    (tested : ∀ t < 828, ∀ s < 78+d, 0 ≤ adjusted d f t s) : Ray.eligible d f := by
  intro n hn
  exact le_trans (mul_nonneg unit_pos.le (tested _ (code_lt n) _ (slide_lt hn))) (adjust_le d n f)

end Signed1184.Scan
#print axioms Signed1184.Scan.pairing
#print axioms Signed1184.Scan.adjust_le
#print axioms Signed1184.Scan.admissible_lower
