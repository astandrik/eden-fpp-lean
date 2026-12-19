import X6Bare
import X6Slices

/-! Direct definitional equality at the boundary between a small computational
kernel and the mathematical model. All table and model references stay explicit. -/
namespace Raw1184
open Signed1184
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 2400000

def interpreted (e : Ink) : Poly.Ink := ⟨e.data⟩
def accepted (a : Input) : Screen.Input := ⟨a.cells,a.count,a.rays,a.prices⟩

theorem photo_eq (e : Ink) (d : Nat) (f : Nat → Int) :
    photo e d f = Poly.photo (interpreted e) d f := by rfl
theorem row_eq (a : Input) (e : Ink) :
    a.rowOK e = (accepted a).rowOK (interpreted e) := by rfl
theorem slot_eq (a : Input) (e : Ink) (d : Nat) :
    a.slotOK e d = (accepted a).slotOK (interpreted e) d := by rfl
theorem segment_eq (a : Input) (z : Nat → Nat) (e : Ink) (n d : Nat) :
    Segment.test a z e n d =
      Signed1184.Segment.test (accepted a) z (interpreted e) n d := by rfl

theorem closed {e : Ink} (he : Poly.Valid 0 828 (interpreted e))
    {a : Input} (hd : a.count ≤ 80) (d : Nat) (hs : d ≤ 20)
    (h : take 0 a.count (a.rowOK e) = true) (q : take 0 159 (a.slotOK e d) = true) :
    Ray.reduced d 0 (fun i j ↦ Screen.val 62 (a.cells j) i) :=
  Pieces.closed he d hs (accepted a) hd h q

theorem portion {base n : Nat} {e : Ink} (he : Poly.Valid base n (interpreted e))
    {a : Input} (hd : a.count ≤ 80) (d : Nat) (hs : d ≤ 20) (z : Nat → Nat)
    (q : take 0 159 (Segment.test a z e n d) = true) :
    Signed1184.Segment.supported d (accepted a) base n :=
  Signed1184.Segment.checked he d hs (accepted a) hd z q

theorem combine {e : Ink} (he : Poly.Valid 0 828 (interpreted e))
    (a : Input) (d : Nat) (h : take 0 a.count (a.rowOK e) = true)
    (q : Signed1184.Segment.supported d (accepted a) 0 828) :
    Ray.reduced d 0 (fun i j ↦ Screen.val 62 (a.cells j) i) :=
  Signed1184.Segment.finish he d (accepted a) h q

end Raw1184
#print axioms Raw1184.photo_eq
#print axioms Raw1184.row_eq
#print axioms Raw1184.slot_eq
#print axioms Raw1184.segment_eq
#print axioms Raw1184.closed
#print axioms Raw1184.portion
#print axioms Raw1184.combine
