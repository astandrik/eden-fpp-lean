import W7Operators

/-! Two lists of current coefficients. The standard physical contact
is recovered at the designated current, with no change to the site laws. -/
namespace Port7
open Signed1329 Arithmetic1329 Finset
set_option autoImplicit false
set_option maxHeartbeats 4800000
set_option maxRecDepth 30000

def seqVal (x : List ℤ) (k : ℤ) := x.getD (k-1).toNat 0

def forward (x : List ℤ) (u : ℕ) (f : Vec) (i : ℤ) : ℤ :=
  tot (span 1 8) fun k => seqVal x k *
    (translate k (site u f) i - site u (translate k f) i)
def rim (y : List ℤ) (u : ℕ) (f : Vec) (i : ℤ) : ℤ :=
  tot (span 1 4) fun k => seqVal y k *
    (scalar k (kernel (site u f)) i - site u (kernel (scalar k f)) i)
def op (x y : List ℤ) (u v : ℕ) (d : ℤ) (f : Vec) (i : ℤ) : ℤ :=
  (b*(2*along u f i + 4*across u v d f i + 4*lin (X u) skew f i)
     - forward x u f i)*stepUnit - rim y u f i

def sideAt (x y : List ℤ) (u v : ℕ) (d : ℤ) (a o c : Vec) : ℤ :=
  let gy := fun i => site v c (i-3*d)
  let py := fun i => kernel (site v c) (i-3*d)
  tot (span (-42) (3*((max 17 (d+6)).toNat+15))) fun i =>
    a i * op x y u v d py i + b*stepUnit^3 * o i * lin (Z u) raw gy i
    - stepUnit^2 * (o i * auxAt (site u py) i + gy i * auxAt (site u a) i)

def mix (n : ℕ) (w : ℕ → ℤ) (a : ℕ → Vec) : Vec :=
  fun i => ∑ j ∈ range n, w j * a j i

def inc (i : ℕ) := incoming (level i) (tag i)
def orig (i : ℕ) := origin (level i) (tag i)
def rawIn (n : ℕ) : Vec := fun i =>
  g (shape n) (threshold n) (mark n) (i-3*height n)
def factor : ℤ := 6 * D^2

def exactWindow (d n : ℕ) : Prop :=
  n ≠ 0 ∧ ∀ k : ℕ, k < 78 → atomMass n k ≠ 0 → 0 ≤ location n k ∧ slot n k < nx d

theorem original_side (u v : ℕ) (d : ℤ) (i j : ℕ) :
    sideAt shifts pp u v d (inc i) (orig i) (inc j) =
      side u v d (level i) (tag i) (level j) (tag j) := by rfl

#print axioms original_side
end Port7
