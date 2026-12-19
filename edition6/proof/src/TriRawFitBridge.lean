import TriRawUnpack
import TriRawConnect

/-! The external rows are compared to projections of the original integer
contacts. This implication avoids any signed carry or truncation assumption. -/
namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 27000
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 350000

theorem read_line {d m n i : ℕ} {xs : List (Fin 4 → ℕ)} {len : ℕ}
    (h : fitRange d m n xs 0 len = true) (sz : xs.length = len) (hi : i<xs.length)
    (t : Fin 4) : fitWord (xs[i] t) (row160 d m n i t) = true := by
  have e := List.all_eq_true.mp h i (by simp [← sz,hi])
  rw [List.getD,List.getElem?_eq_getElem hi] at e
  simp only [Option.getD,fitLine,Bool.and_eq_true] at e
  change (fitWord (xs[i] 0) (row160 d m n i 0) = true ∧
    fitWord (xs[i] 1) (row160 d m n i 1) = true) ∧
    (fitWord (xs[i] 2) (row160 d m n i 2) = true ∧
    fitWord (xs[i] 3) (row160 d m n i 3) = true) at e
  fin_cases t
  · exact e.1.1
  · exact e.1.2
  · exact e.2.1
  · exact e.2.2

theorem fitted_of {d m n len : ℕ} {xs : List (Fin 4 → ℕ)}
    (h : central d m n) (e : ExactFast d m n) (ok : Passed d m n)
    (accepted : fitRange d m n xs 0 len = true)
    (sz : xs.length = len) (count : len = 4*(d+69)) : Fitted d m n xs := by
  refine ⟨sz.trans count,fun i hi t ↦ (check_digits _ _ (read_line accepted sz hi t)).1,?_⟩
  intro i hi t k hk
  have lt := hi.trans_eq (sz.trans count)
  obtain ⟨lower,shift⟩ := (check_digits _ _ (read_line accepted sz hi t)).2 k hk
  obtain ⟨digit_eq,cap⟩ := digits_of t h lt e ok k hk
  rw [digit_eq,digits160] at shift
  rw [abs_le] at cap
  rw [abs_le]
  omega

end EdenTri.Raw
#print axioms EdenTri.Raw.read_line
#print axioms EdenTri.Raw.fitted_of
