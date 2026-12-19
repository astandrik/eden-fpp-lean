import X6Proof

/-! Join checked spans. A child's offset is fixed by the size of the left sibling. -/
namespace Signed1184.Pieces
open Screen
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

def take (n m : ℕ) (p : ℕ → Bool) : Bool :=
  (List.range m).all fun k ↦ p (n+k)

theorem join {a n m : ℕ} {p : ℕ → Bool}
    (left : take a n p = true) (right : take (a+n) m p = true) :
    take a (n+m) p = true := by
  simp only [take,List.all_eq_true,List.mem_range] at *
  intro i hi
  by_cases h : i < n
  · exact left i h
  · have e := right (i-n) (by omega)
    rwa [show a+n+(i-n)=a+i by omega] at e

theorem apply_span {n : ℕ} {p : ℕ → Bool} (ok : take 0 n p = true) :
    ∀ k < n, p k = true := by
  simpa only [take,List.all_eq_true,List.mem_range,zero_add] using ok

theorem closed {E : Poly.Ink} (he : Poly.Valid 0 828 E) (d : ℕ) (hd : d ≤ 20)
    (A : Input) (hn : A.count ≤ 80)
    (rays : take 0 A.count (A.rowOK E) = true)
    (cells : take 0 159 (A.slotOK E d) = true) :
    Ray.reduced d 0 (fun i j ↦ A.record j i) :=
  A.supports he d hd hn (apply_span rays) (apply_span cells)

end Signed1184.Pieces
#print axioms Signed1184.Pieces.join
#print axioms Signed1184.Pieces.apply_span
#print axioms Signed1184.Pieces.closed
