import BaseFast

/-! Address-based verifier of the two gap families. The base table is a witness,
validated by a separate pass. Addresses are MSB first. -/
namespace EdenLowWire
open EdenBaseFast

def bottom : Nat → Int
  | 0 => 3174609244
  | 1 => -1000000015
  | 2 => -99999998
  | 3 => -48000002
  | 4 => -221413
  | _ => -1595

def topPrice : Nat → Int
  | 0 => 74954557419
  | 1 => 521104075
  | 2 => 56553371
  | 3 => 11369479
  | 4 => 450
  | _ => 26

def tipLimit : Nat → Int
  | 0 => 1003246806
  | 1 => -1599937360
  | 2 => -841756427
  | 3 => -686778857
  | 4 => -5359573
  | _ => -69231

def floorLimit : Nat → Int
  | 0 => 24469435
  | 1 => 3235655
  | 2 => -20425477
  | 3 => -16665144
  | 4 => -130052
  | _ => -1683

def limit (k : Nat) := if k < 2 then cut k else cut k + 10

def rim (g u : Data) (k n t : Nat) : Int :=
  let d := digit k n (5+k)
  u k n + 2 * descent g k n (stride k (5+k)) d (g k n) t d

def cap (R : Data) (k n m t : Nat) : Int :=
  if k < 5 then R (k+1) (encode (k+1) fun j =>
    min (cut (k+1)) (if j = 6+k then t else digit k n j + m))
  else -28

def equalCap (R : Data) (k n t : Nat) : Int :=
  if k = 5 then -42 else cap R k n 0 t

theorem equalCap_le (R : Data) (k n t : Nat) : equalCap R k n t ≤ cap R k n 0 t := by
  by_cases h : k = 5
  · subst k
    simp [equalCap, cap]
  · simp [equalCap,h]

def mirror (k n : Nat) := encode k (fun j => digit k n (5+k-j))
def flip (k n t : Nat) := encode k (fun j => if j = 0 then t else digit k n (6+k-j))
def top (k n m : Nat) := encode k (fun j =>
  if j = 0 then 0 else min (cut k) (digit k n (6+k-j)+m))
def raised (k n m : Nat) := encode k (fun j =>
  if j = 5+k then 0 else min (cut k) (digit k n j+m))

def plus (g : Data) (k n m : Nat) (p : Int × Int) : Int × Int :=
  let d := 59*p.1/100
  (d, (59*p.2 + 99)/100 + 2*(g k (raised k n m) - d))

def greater (g R u : Data) (k n : Nat) : Nat → (Int × Int) → Nat → Bool
  | _, _, 0 => true
  | i, p, left+1 =>
    let m := i+1
    let q := plus g k n m p
    decide (q.2 + rim g u k (top k n m) (min (cut k) (digit k n 0 + m)) ≤ cap R k n m 0)
      && greater g R u k n m q left

def same (g R u : Data) (k n : Nat) : Bool :=
  (List.range (cut k + 1)).all fun t =>
    let j := flip k n t
    if valid k j then
      decide (rim g u k n t + rim g u k j (digit k n 0) ≤ cap R k n 0 t)
    else true

def ok (g f R u : Data) (k n : Nat) : Bool :=
  if valid k n then
    let j := mirror k n
    decide (g k j = g k n ∧ f k j = -f k n ∧ R k j = R k n ∧
      bottom k ≤ g k n ∧ g k n ≤ topPrice k ∧ floorLimit k ≤ cap R k n (limit k) 0) &&
      (same g R u k n && greater g R u k n 0 (g k n, rim g u k n 0) (limit k))
  else true

def tested (g f R u : Data) (k n : Nat) : Bool :=
  baseWord 13728492 g f R u k n && ok g f R u k n

def segment (g f R u : Data) (k start len : Nat) :=
  (List.range' start len).all fun n => tested g f R u k n

def tips (g f R : Data) (k : Nat) := decide (tip 13728492 g f R k = tipLimit k)

def whole (g f R u : Data) := (List.range 6).all fun k =>
  tips g f R k && segment g f R u k 0 (count k)

end EdenLowWire
