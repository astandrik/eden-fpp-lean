import Stripe
import BoundProof

/-! A state is a nonempty front row in bits 7 through 13 and a rear row
in bits 0 through 6. A slot identifies directed endpoints in two retained
rows and the row immediately ahead. -/
namespace EdenStrip
open Wide

abbrev Slot := Nat × Nat

def slots : List Slot :=
  [(0,1),(0,7),(1,0),(1,2),(1,8),(2,1),(2,3),(2,9),(3,2),(3,4),(3,10),(4,3),(4,5),(4,11),(5,4),(5,6),(5,12),(6,5),(6,13),(7,0),(7,8),(7,14),(8,1),(8,7),(8,9),(8,15),(9,2),(9,8),(9,10),(9,16),(10,3),(10,9),(10,11),(10,17),(11,4),(11,10),(11,12),(11,18),(12,5),(12,11),(12,13),(12,19),(13,6),(13,12),(13,20)]

def Legal (p : Slot) : Prop :=
  p.1 < 14 ∧ p.2 < 21 ∧ (
    (p.1+1 = p.2 ∧ p.1%7 < 6) ∨ (p.2+1 = p.1 ∧ 0 < p.1%7) ∨
    p.1 + 7 = p.2 ∨ p.2 + 7 = p.1)

instance (p : Slot) : Decidable (Legal p) := by unfold Legal; infer_instance

theorem geometry : slots.Nodup ∧ slots.length ≤ 45 ∧ ∀ p ∈ slots, Legal p := by
  decide +kernel

def live (n : Nat) (p : Slot) : Bool :=
  n.testBit p.1 && (if p.2 < 14 then !(n.testBit p.2) else true)

def child (n : Nat) (p : Slot) :=
  if p.2 < 14 then 2^p.2+n else 2^(p.2-7)+n/128

def credit (p : Slot) : Nat := if p.2 < 14 then 0 else 5143270

def mask (p : Slot) : Nat :=
  let src := EdenStencil.test 2 14 p.1 (· == 1)
  if p.2 < 14 then src &&& EdenStencil.test 2 14 p.2 (· == 0) else src

/-- At each step duplicate one entry into 128 consecutive low-row choices. -/
def stretch (v j : Nat) : Nat → Nat
  | 0 => 0
  | r+1 => splat 128 (lane v j) ||| (stretch v (j+1) r <<< (80*128))

def nextVec (v : Nat) (p : Slot) : Nat :=
  if p.2 < 14 then v >>> (80*(2^p.2)) else stretch v (2^(p.2-7)) 128

def allowedVec (v : Nat) (p : Slot) : Nat :=
  v + splat 16384 (credit p)

def total (vec : Slot → Nat) : List Slot → Nat
  | [] => 0
  | p :: ps => (vec p &&& mask p) + total vec ps

def after (v : Nat) := (splat 16384 10000000 + total (nextVec v) slots) >>> (80*128)
def before (v : Nat) := total (allowedVec v) slots >>> (80*128)

def accepts (v : Nat) : Bool :=
  LatticeNums.boundsTest 16384 v && (lane v 128 == 9954419) &&
  fits 16256 (after v) && fits 16256 (before v) && leAll 16256 (after v) (before v)

end EdenStrip
#print axioms EdenStrip.geometry
