import X6Proof
import X6Layout

/-! A common certified matrix for different vertical displacements. The extra leading
positions of the longer matrix are compared with the first position of the shorter
one. A law beyond the top cutoff still has zero weight there. -/
namespace Signed1184.Lift
open Poly Scan Screen Finset
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 20000
set_option exponentiation.threshold 2048

def amount : ℤ := 10^139 / 2^61
theorem positive : 0 < amount := by decide +kernel

def aligned (d e : ℕ) (f : Column) (k : ℕ) : ℤ :=
  f (k-3*(e-d))

theorem pad_eq {d e : ℕ} (de : d ≤ e) (f : Column) (a : ℕ) :
    pad e (aligned d e f) (a + 3*(e-d)) = pad d f a := by
  unfold aligned pad nx
  split_ifs
  · exact congrArg f (by omega)
  · omega
  · omega
  · rfl

def choose (d e l : ℕ) := 13 + (slide l + (e-d))*828 + code l
theorem choose_bounds {d e l : ℕ} (de : d ≤ e) (hl : admissible d l) :
    admissible e (choose d e l) ∧ code (choose d e l) = code l ∧
      slide (choose d e l) = slide l + (e-d) := by
  have a := code_lt l
  have b := slide_lt hl
  have h : 13 ≤ choose d e l := by unfold choose; omega
  have b1 : code (choose d e l) = lid (choose d e l) := if_neg (by omega)
  have b2 : lid (choose d e l) = (choose d e l - 13)%828 := if_neg (by omega)
  have b3 : slide (choose d e l) = (choose d e l - 13)/828 := by
    rw [slide, if_neg (by omega),if_neg (by omega)]
  rw [b1,b2,b3]
  unfold choose admissible
  omega

theorem aligned_sum {d e l : ℕ} (de : d ≤ e) (hl : admissible d l) (f : Column) :
    (∑ i ∈ range (nx e), aligned d e f i * weight e (choose d e l) i) =
    ∑ i ∈ range (nx d), f i * weight d l i := by
  have hc := choose_bounds de hl
  rw [pairing,pairing,hc.2.1,hc.2.2]
  refine sum_congr rfl fun k _ ↦ ?_
  rw [show 3*(slide l + (e-d)) + k = 3*slide l + k + 3*(e-d) by omega,pad_eq de]

def comparison (d e : ℕ) (A B : Matrix) : Prop :=
  ∀ i < nx e, ∀ j < ny, amount * A i j ≤ B (i-3*(e-d)) j

theorem monotone {d e : ℕ} {A B : Matrix} (de : d ≤ e)
    (low : Ray.reduced e 0 A) (h : comparison d e A B) :
    Ray.reduced d 0 B := by
  intro l r hl hr
  have ok := low _ _ (choose_bounds de hl).1 hr
  refine (mul_nonneg positive.le ok).trans ?_
  let f := fun i ↦ ∑ j ∈ range (nx 0), B i j * weight 0 r j
  calc
    _ ≤ ∑ i ∈ range (nx e), aligned d e f i * weight e (choose d e l) i := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      rw [mul_left_comm,mul_comm (aligned d e f i)]
      apply mul_le_mul_of_nonneg_left _ (weight_nonneg _ _ _)
      unfold aligned f
      rw [mul_sum]
      exact sum_le_sum fun j hj ↦ by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right (h _ (mem_range.mp hi) _ (mem_range.mp hj))
          (weight_nonneg _ _ _)
    _ = _ := by
      rw [aligned_sum de hl]
      exact sum_congr rfl fun _ _ ↦ mul_comm _ _

open Layout (peak)

theorem peak_ok (f : Column) (m i : ℕ) (hi : i ≤ m) : f i ≤ peak f m := by
  induction m with
  | zero => simp [peak,show i=0 by omega]
  | succ m ih =>
    rw [peak]
    by_cases h : i=m+1
    · exact le_max_of_le_left (by rw [h])
    · exact le_max_of_le_right (ih (by omega))

theorem peak_size (f : Column) (m : ℕ) (h : ∀ i, |f i| ≤ 2^62) :
    |peak f m| ≤ 2^62 := by
  induction m with
  | zero => exact h 0
  | succ m ih =>
    have q := h (m+1)
    rw [peak]
    simp only [abs_le] at *
    omega

def short (d e : ℕ) (A : Input) (j i : ℕ) :=
  if i = 0 then peak (A.record j) (3*(e-d)) else A.record j (i+3*(e-d))

theorem size (d e : ℕ) (A : Input) (j i : ℕ) : |short d e A j i| ≤ 2^62 := by
  rw [short]
  split
  · exact peak_size _ _ (fun _ ↦ val_bound _ _ _)
  · exact val_bound _ _ _

theorem shorten {d e : ℕ} {A : Input} {B : Matrix} (de : d ≤ e)
    (t : ∀ i < nx d, ∀ j < ny, amount * short d e A j i ≤ B i j) :
    comparison d e (fun i j ↦ A.record j i) B := by
  intro i hi j hj
  have q := t (i-3*(e-d)) (by unfold nx at *; omega) j hj
  refine le_trans (mul_le_mul_of_nonneg_left ?_ positive.le) q
  rw [short]
  split
  · exact peak_ok _ _ _ (by omega)
  · rw [Nat.sub_add_cancel (by omega : 3*(e-d) ≤ i)]

end Signed1184.Lift
#print axioms Signed1184.Lift.positive
#print axioms Signed1184.Lift.choose_bounds
#print axioms Signed1184.Lift.aligned_sum
#print axioms Signed1184.Lift.monotone
#print axioms Signed1184.Lift.size
#print axioms Signed1184.Lift.shorten
