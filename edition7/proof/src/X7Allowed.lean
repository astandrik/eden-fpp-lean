import W7Core

/-! No nonempty part of the four-row window can be closed to all
actual neighbours while failing every possible exit test. -/
namespace Signed1329
open Arithmetic1329
set_option autoImplicit false

abbrev Lags := Int → Prop

def NoExit.row (u : Nat) (A : Lags) : Prop :=
  ∀ k : Int, A k → 0 ≤ k ∧ k < 3 ∧ occupied u k = true ∧
    (occupied u (k-1) = true → A (k-1)) ∧ (occupied u (k+1) = true → A (k+1))

def NoExit.link (h : Int) (w : Nat) (A B : Lags) : Prop :=
  ∀ k : Int, A k → k+h < 4 ∧ (occupied w (k+h) = true → B (k+h))

def NoExit.side (u w : Nat) (h x : Int) (A B : Lags) : Prop :=
  NoExit.row u A ∧ NoExit.row w B ∧ NoExit.link h w A B ∧ NoExit.link (-h) u B A ∧
    ∀ k : Int, B k → -k > x+3

def NoExit.window (d : Int) (u v w z : Nat) (h x g y : Int) : Prop :=
  ∀ A B C E : Lags, NoExit.side u w h x A B → NoExit.side v z g y C E →
    NoExit.link d v A C → NoExit.link (-d) u C A →
    ∀ k : Int, ¬ A k ∧ ¬ B k ∧ ¬ C k ∧ ¬ E k

def gateX (n : Nat) : Int := threshold n - if mark n = 3 then 0 else 5

def allowed (d u v l r : Nat) : Prop :=
  NoExit.window (d:Int) u v (shape l) (shape r) (height l) (gateX l) (height r) (gateX r)
end Signed1329
