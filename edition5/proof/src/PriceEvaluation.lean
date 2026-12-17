import PriceProduct

/-! The envelope over 156 right anchors, evaluated via signed polynomial products. -/
namespace EdenPrice.Lanes
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 12000

variable (N : ℕ) (A : ℕ → ℕ → ℤ) (m r : ℕ → ℤ) (b : CellWord)

def major (j : ℕ) : ℤ :=
  |leftProduct N A m j| + leftProduct N (fun i j ↦ |A i j|) r j

def rowError (k : ℕ) : ℤ :=
  ∑ i ∈ Finset.range N, r i * |inner (A i) (aligned (signal b true) k)|

def total (k : ℕ) : ℤ :=
  inner (leftProduct N A m) (aligned (signal b true) k) +
  inner (major N A m r) (aligned (signal b false) k) +
  rowError N A r b k

theorem contact_left (v w : ℕ → ℤ) :
    contact (Finset.range N) (Finset.range 399) A v w = inner (leftProduct N A v) w := by
  unfold contact inner leftProduct
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]

theorem expand (k : ℕ) :
    total N A m r b k =
    envelope (Finset.range N) (Finset.range 399) A m r
      (aligned (signal b true) k) (aligned (signal b false) k) := by
  unfold envelope
  rw [contact_left,contact_left]
  unfold total major rowError inner leftProduct
  simp_rw [add_mul, Finset.sum_add_distrib]
  ring

def evalError (p : ℕ → Triple) : ℤ :=
  let y := make b true
  subtotal N fun i ↦
    if r i == 0 then 0 else r i * absPacket 156 (convolution (p i) y)

def evalMajor (p : ℕ → Triple) : Triple :=
  rowAdd (rowAbs (combine N p m)) (combine N (fun i ↦ rowAbs (p i)) r)

def evaluate (p : ℕ → Triple) : ℤ :=
  convolution (combine N p m) (make b true) +
  convolution (evalMajor N m r p) (make b false) +
  evalError N r b p

theorem bound_inner (x : ℕ → ℤ) (f : ℕ → ℕ → ℤ) (k : ℕ) (e : ℕ)
    (hx : ∀ j<399, |x j| ≤ (2:ℤ)^e) (hf : Allowed f) :
    |inner x (aligned f k)| ≤ (2:ℤ)^e * 2^73 := by
  refine le_trans (Finset.abs_sum_le_sum_abs _ _) ?_
  calc
    _ ≤ ∑ _j ∈ Finset.range 399, (2:ℤ)^e * 2^64 := by
      refine Finset.sum_le_sum fun j hj ↦ ?_
      rw [abs_mul]
      exact mul_le_mul (hx j (Finset.mem_range.mp hj))
        ((hf (j%3) (by omega)).1 _) (abs_nonneg _) (by positivity)
    _ = (2:ℤ)^e * (399*2^64) := by simp; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (by decide) (by positivity)

theorem major_bound (hN : N ≤ 512) (hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67)
    (hm : ∀ i<N, |m i| ≤ (2:ℤ)^64) (hr : ∀ i<N, |r i| ≤ (2:ℤ)^64) :
    ∀ j<399, |major N A m r j| ≤ (2:ℤ)^141 := by
  intro j hj
  have w := leftProduct_bound N hN A m hA hm j hj
  have v := leftProduct_bound N hN (fun i j ↦ |A i j|) r
    (fun i hi t ht ↦ by rw [abs_abs]; exact hA i hi t ht) hr j hj
  unfold major
  refine le_trans (abs_add_le _ _) ?_
  rw [abs_abs]
  omega

theorem total_bound (hN : N ≤ 512) (hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67)
    (hm : ∀ i<N, |m i| ≤ (2:ℤ)^64) (hr : ∀ i<N, |r i| ≤ (2:ℤ)^64) (k : ℕ) :
    |total N A m r b k| ≤ (2:ℤ)^217 := by
  have x := bound_inner (leftProduct N A m) _ k 140
    (leftProduct_bound N hN A m hA hm) (allowed b true)
  have y := bound_inner (major N A m r) _ k 141
    (major_bound N A m r hN hA hm hr) (allowed b false)
  have z : |rowError N A r b k| ≤ (2:ℤ)^214 := by
    refine le_trans (Finset.abs_sum_le_sum_abs _ _) ?_
    calc
      _ ≤ ∑ _i ∈ Finset.range N, (2:ℤ)^64 * (2^67 * 2^73) := by
        refine Finset.sum_le_sum fun i hi ↦ ?_
        have it := Finset.mem_range.mp hi
        rw [abs_mul,abs_abs]
        exact mul_le_mul (hr i it) (bound_inner _ _ k 67 (hA i it) (allowed b true))
          (abs_nonneg _) (by decide)
      _ = (N:ℤ)*((2:ℤ)^64*(2^67*2^73)) := by simp
      _ ≤ _ := by omega
  unfold total
  refine le_trans (abs_add_le _ _) ?_
  exact le_trans (add_le_add (le_trans (abs_add_le _ _) (add_le_add x y)) z) (by decide)

theorem evalError_eq (p : ℕ → Triple)
    (hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67)
    (hp : ∀ i<N, p i = coefficients (A i)) :
    evalError N r b p = series 156 (rowError N A r b) := by
  unfold evalError rowError
  dsimp only
  rw [subtotal_eq,series_linear 156 (Finset.range N) r
    (fun t i ↦ |inner (A i) (aligned (signal b true) t)|)]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  have ilt := Finset.mem_range.mp hi
  have small : ∀ j<399, |A i j| ≤ (2:ℤ)^148 :=
    fun j hj ↦ le_trans (hA i ilt j hj) (by decide)
  by_cases hz : r i = 0
  · simp [hz]
  rw [if_neg (by simpa only [beq_iff_eq] using hz),hp i ilt,make_eq,
      convolution_eq _ _ small (allowed b true),abs_series]
  intro k _
  exact lt_of_le_of_lt (bound_inner _ _ k 67 (hA i ilt) (allowed b true)) (by decide)

theorem evaluate_eq (p : ℕ → Triple)
    (hN : N ≤ 512) (hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67)
    (hm : ∀ i<N, |m i| ≤ (2:ℤ)^64) (hr : ∀ i<N, |r i| ≤ (2:ℤ)^64)
    (hp : ∀ i<N, p i = coefficients (A i)) :
    evaluate N m r b p = series 156 (total N A m r b) := by
  have l : ∀ j<399, |leftProduct N A m j| ≤ (2:ℤ)^148 :=
    fun j hj ↦ le_trans (leftProduct_bound N hN A m hA hm j hj) (by decide)
  have u : ∀ j<399, |major N A m r j| ≤ (2:ℤ)^148 :=
    fun j hj ↦ le_trans (major_bound N A m r hN hA hm hr j hj) (by decide)
  have ab : ∀ i<N, rowAbs (p i) = coefficients (fun j ↦ |A i j|) := by
    intro i hi
    rw [hp i hi]
    exact rowAbs_eq _ (fun j hj ↦ le_trans (hA i hi j hj) (by decide))
  unfold evaluate evalMajor
  rw [combine_eq N p m A hp,combine_eq N _ r (fun i j ↦ |A i j|) ab,rowAbs_eq _ l,rowAdd_eq,
      make_eq,make_eq,convolution_eq _ _ l (allowed b true)]
  change _ + convolution (coefficients (major N A m r)) _ + _ = _
  rw [convolution_eq _ _ u (allowed b false),evalError_eq N A r b p hA hp]
  unfold series total
  simp only [add_mul,Finset.sum_add_distrib]

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.evaluate_eq
#print axioms EdenPrice.Lanes.total_bound
