import Q7SepRight
import Q7SepBook
/-! Consume only unconditional checks for the exact integer data of the instance. -/
namespace EdenQuad.GridFee
open Paid
set_option autoImplicit false
set_option maxHeartbeats 5000000

theorem instance_done {d m n : ℕ} {g : Bool} {xs : List Atlas}
    {l r : Four} {u : EdenSeven.Tree}
    (hd : d ≤ 16) (fit : Raw.Fitted d m n xs)
    (le : Strips l (bonus (left d m) (right n)))
    (re : Strips r (bonus (right n) (left d m)))
    (p : EdenSeven.Complete u EdenSeven.book d
      (EdenSeven.price EdenSeven.book.head EdenSeven.book.bank l)
      (EdenSeven.price EdenSeven.book.head EdenSeven.book.bank r)
      (flagL d m n g) (flagR d m n g) xs) :
    ∃ rs, Rectangle d m n g rs :=
  ⟨_,rectangle hd book_proved fit (budget book_proved le) (budget book_proved re) p⟩

def Account (d m n : ℕ) := Size d m n ∧ Covered d m n

theorem common {d m n : ℕ} {xs : List Atlas}
    (fit : Raw.Fitted d m n xs)
    (a : ∃ rs, Rectangle d m n false rs) (b : ∃ rs, Rectangle d m n true rs) :
    Account d m n := by
  refine ⟨boxSize fit,?_⟩
  rintro (_|_) _
  · exact a
  exact b

theorem separate {d m n : ℕ} {xs : List Atlas}
    (fit : Raw.Fitted d m n xs) (h : ¬shared d m n)
    (a : ∃ rs, Rectangle d m n false rs) : Account d m n := by
  refine ⟨boxSize fit,?_⟩
  rintro (_|_) e
  · exact a
  exact (h (e rfl)).elim

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.instance_done
#print axioms EdenQuad.GridFee.common
#print axioms EdenQuad.GridFee.separate
