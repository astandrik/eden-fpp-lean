import BoundProof
import LowWire

/-! A one-level reduction keeps closed checks local to four packed constants. -/
namespace LatticeNums
open EdenBaseFast

def single (x : Nat) : Data := fun _ i ↦ (Wide.lane x i : Int) - 2^46

theorem single_descent {g g' : Data} {k : Nat} (h : ∀ n, g k n = g' k n)
    (n step d : Nat) (v : Int) (t len : Nat) :
    descent g k n step d v t len = descent g' k n step d v t len := by
  induction len with
  | zero => rfl
  | succ len ih => rw [descent, descent, ih, h]

theorem single_sum {g g' : Data} {k : Nat} (h : ∀ n, g k n = g' k n)
    (n up : Nat) (v : Int) (len : Nat) :
    sumRows g k n up v len = sumRows g' k n up v len := by
  induction len with
  | zero => rfl
  | succ len ih =>
    rw [sumRows, sumRows, ih]
    simp only [row, h, single_descent h]

theorem single_tip {g f R g' f' R' : Data} {k : Nat} (hg : ∀ n, g k n = g' k n)
    (hf : ∀ n, f k n = f' k n) (hr : ∀ n, R k n = R' k n) :
    tip 13728492 g f R k = tip 13728492 g' f' R' k := by
  simp only [tip, base, hg, hf, hr, single_sum hg]

end LatticeNums
