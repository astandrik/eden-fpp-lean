import Q7RawConnect
import Q7RawFit

/-! The row guard, all four digit equalities, and the input count are checked
together. No recentering is needed with 256-bit columns and 95-bit bias. -/
namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 27000
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 350000

def fitLine (d m n i : ℕ) (f : Fin 4 → ℕ) : Bool :=
  let high := biased d m n i
  check cache d m n i &&
    ((f 0 == weave high 0 && f 1 == weave high 1) &&
    (f 2 == weave high 2 && f 3 == weave high 3))

def fitRange (d m n : ℕ) (xs : List (Fin 4 → ℕ)) (start size : ℕ) : Bool :=
  (List.range' start size).all (fun i ↦ fitLine d m n i (xs.getD i (fun _ ↦ 0)))

theorem fit_append {d m n a x y : ℕ} {xs : List (Fin 4 → ℕ)}
    (first : fitRange d m n xs a x = true) (second : fitRange d m n xs (a+x) y = true) :
    fitRange d m n xs a (x+y) = true := by
  rw [fitRange,← List.range'_append,List.all_append,Bool.and_eq_true,one_mul]
  exact ⟨first,second⟩

theorem read_line {d m n i : ℕ} {xs : List (Fin 4 → ℕ)} {len : ℕ}
    (h : fitRange d m n xs 0 len = true) (sz : xs.length = len) (hi : i<xs.length) :
    check cache d m n i = true ∧ ∀ t : Fin 4, xs[i] t = row256 d m n i t := by
  have e := List.all_eq_true.mp h i (by simp [← sz,hi])
  rw [List.getD,List.getElem?_eq_getElem hi] at e
  simp only [Option.getD,fitLine,Bool.and_eq_true,beq_iff_eq] at e
  refine ⟨e.1,?_⟩
  intro t
  fin_cases t
  · exact e.2.1.1
  · exact e.2.1.2
  · exact e.2.2.1
  · exact e.2.2.2

theorem fitted_of {d m n len : ℕ} {xs : List (Fin 4 → ℕ)}
    (h : central d m n) (e : ExactFast d m n)
    (accepted : fitRange d m n xs 0 len = true)
    (sz : xs.length = len) (count : len = 4*(d+69)) : Fitted d m n xs := by
  have ok : Passed d m n := fun i hi ↦
    (read_line accepted sz (hi.trans_eq (sz.trans count).symm)).1
  refine ⟨sz.trans count,?_,?_⟩
  · intro i hi t
    rw [(read_line accepted sz hi).2]
    exact output_size t h (hi.trans_eq (sz.trans count)) e ok
  · intro i hi t k hk
    rw [(read_line accepted sz hi).2]
    exact digits_of t h (hi.trans_eq (sz.trans count)) e ok k hk

end EdenQuad.Raw
#print axioms EdenQuad.Raw.read_line
#print axioms EdenQuad.Raw.fitted_of
