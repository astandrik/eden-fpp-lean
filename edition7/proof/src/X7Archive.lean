import X7Stones
import X7Transfer
import X7Book

namespace Raw1329.Stone
open Signed1329
set_option autoImplicit false
set_option maxRecDepth 48000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 22000000

def formal (a n : Nat) : Book.Leaf :=
  let r := sample a n
  ⟨r.l₀,r.l₁,r.l₂,r.h₀,r.h₁,r.h₂⟩

theorem row_valid {a n : Nat} (ok : Book.make a n = formal a n) :
    Poly.Valid a n (interpreted (piece a n)) :=
  Book.leaf_eq ok

def eqInk (A B : Ink) : Bool :=
  [false,true].all fun up => (List.range 3).all fun c => A.data up c == B.data up c

theorem transfer {a n : Nat} {A B : Ink} (h : Poly.Valid a n (interpreted A))
    (eq : eqInk A B = true) : Poly.Valid a n (interpreted B) := by
  intro up c hc
  have p := List.all_eq_true.mp (List.all_eq_true.mp eq up (by cases up <;> simp)) c
    (List.mem_range.mpr hc)
  exact (eq_of_beq p).symm.trans (h up c hc)

theorem combine {a n m : Nat} (hl : Poly.Valid a n (interpreted (piece a n)))
    (hr : Poly.Valid (a+n) m (interpreted (piece (a+n) m)))
    (eq : eqInk (append (piece a n) (piece (a+n) m) n) (piece a (n+m)) = true) :
    Poly.Valid a (n+m) (interpreted (piece a (n+m))) :=
  transfer (A := append (piece a n) (piece (a+n) m) n) (Book.valid_append hl hr) eq

end Raw1329.Stone
#print axioms Raw1329.Stone.row_valid
#print axioms Raw1329.Stone.combine
