import Q7RawSeries
import Q7RawIdentity

/-! Fast exact-kernel evaluation from reusable end rows, jump corrections,
transposed high profiles and high rows with opposite fees. These integer
arrays are parameters until their equalities have been proved. -/
namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 300000

def joinNat (k : ℕ) : List ℕ → ℕ
  | [] => 0
  | x::xs => x + (joinNat k xs <<< k)

abbrev Slice := ℕ → ℤ
abbrev Coords := List (ℕ × ℤ)

def idx (x : ℤ) (s : Fin 4) : ℕ := 4*(x+2).toNat+s.val

def endLine (E : Slice) (x : ℤ) (s : Fin 4) : ℤ :=
  if x<31 then E (4*(x+29).toNat+s.val) else 0

def adjustment (A : Slice) (x : ℤ) (s : Fin 4) : ℤ :=
  if x< -20 then A 0 else if x < 13 then A (4*(x+20).toNat+s.val) else 0

def advance (z : ℤ) (k : ℕ) : ℤ := z * ((1:ℕ) <<< (1536*k) : ℕ)

def taken (d n k : ℕ) : Prop :=
  k=d ∨ (k<d ∧ (d=k+1 → n≠1 ∧ n≠2) ∧ (d=k+2 → n≠2 ∧ n≠3))
instance (d n k : ℕ) : Decidable (taken d n k) := by unfold taken; infer_instance

def destination (m k : ℕ) :=
  if k=0 then (if m=1 ∨ m=2 then 3 else 0) else min k 2

def count (d n : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => count d n k + if taken d n (k+1) then 1 else 0

def ticksWord (A : ℕ → Slice) (d m n : ℕ) (x : ℤ) (s : Fin 4) : ℕ → ℤ
  | 0 => 0
  | k+1 =>
      ticksWord A d m n x s k +
        if taken d n (k+1) then
          advance (adjustment (A (destination m k)) (x-(k+1:ℕ)) s) (k+1)
        else 0

def many (d n : ℕ) := count d n d

def prefixLine (E : Slice) (A : ℕ → Slice) (d m n : ℕ) (x : ℤ) (s : Fin 4) : ℤ :=
  endLine E x s + ticksWord A d m n x s d - (many d n : ℤ) * adjustment (A m) x s

def pad : ℕ := ((2^(384*132)-1)/(2^384-1))*2^376

def slot (num i : ℕ) : ℤ := (((num >>> (384*i)) &&& (2^384-1)) : ℕ) - (2:ℤ)^376

def against (base : ℕ) (num : ℕ) : Coords → ℤ
  | [] => 0
  | p::xs => p.2 * slot num (base+p.1) + against base num xs

def frontWord (d : ℕ) (R : Coords) (w : ℤ) : ℤ :=
  against (4*d) (w+pad).toNat (R.takeWhile (fun p ↦ p.1+4*d<132))

def mode (d n : ℕ) : ℕ :=
  if n=0 ∨ d≤1 ∨ (n=3 ∧ d=2) then n
  else if n=1 then 4 else if n=2 then (if d=2 then 5 else 6) else 7

def behind (V : Slice) (p : Pt) : ℤ :=
  if p.1 < 31 then V (4*(p.1+18).toNat+p.2.val) else 0

def backWord (V : Slice) (d m : ℕ) (x : ℤ) (s : Fin 4) : ℤ :=
  score01 (table01 (cls ⟨0,m⟩) (some (x,s))) (fun p ↦ behind V (p.1-d,p.2))

structure Cache where
  E : ℕ → Slice
  A : ℕ → Slice
  R : ℕ → Coords
  V : ℕ → Slice

def laneWord (c : Cache) (d m n : ℕ) (x : ℤ) (s : Fin 4) : ℤ :=
  frontWord d (c.R n) (prefixLine (c.E m) c.A d m n (x+d) s) +
    backWord (c.V (mode d n)) d m (x+d) s

def check (c : Cache) (d m n : ℕ) (i : ℕ) : Bool :=
  clear 276 (biasWord 276 (laneWord c d m n (((i/4:ℕ):ℤ)-d-29) ⟨i%4,by omega⟩))

def checked (c : Cache) (d m n start count : ℕ) : Bool :=
  (List.range' start count).all (check c d m n)

end EdenQuad.Raw
#check EdenQuad.Raw.laneWord
