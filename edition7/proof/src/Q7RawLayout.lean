import Q7RawTerms
import Q7RawSeries

/-! The four marks and the three residues live in disjoint strips.
Every column of the right-hand atom variable is encoded exactly once. -/
namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 4500000
set_option exponentiation.threshold 350000

def packPos (k : ℕ) (t : Fin 4) : ℕ := 69*t.val + 23*(k%3) + k/3

def item (k : ℕ) (t : Fin 4) : Term :=
  (((k:ℤ)-29,t),((1:ℕ) <<< (768*packPos k t):ℕ))

def heads (k : ℕ) := [item k 0,item k 1,item k 2,item k 3]

def basis : Terms := (List.range 69).flatMap heads

def high (n : ℕ) : Terms := spread ⟨0,n⟩ basis

def low (d m n : ℕ) : Terms := spread ⟨-(d:ℤ),m⟩ (high n)

def large (d m n : ℕ) (x : ℤ) (s : Fin 4) : ℤ :=
  let i : Row := ⟨-(d:ℤ),m⟩
  let j : Row := ⟨0,n⟩
  assemble (phi (total (high n))) (side (total basis) i j)
    (skew (total (high n)) i) (psi (total (low d m n))) i j (some (x,s))

theorem large_eq (d m n : ℕ) (x : ℤ) (s : Fin 4) :
    large d m n x s = total basis (contactInt01 ⟨-(d:ℤ),m⟩ ⟨0,n⟩ (some (x,s))) := by
  have a : total (high n) = push (total basis) ⟨0,n⟩ := funext (spread_eq _ _)
  have b : total (low d m n) = push (total (high n)) ⟨-(d:ℤ),m⟩ := funext (spread_eq _ _)
  rw [contact_identity (total_linear basis),large]
  rw [b,a]

end EdenQuad.Raw
#print axioms EdenQuad.Raw.large_eq
