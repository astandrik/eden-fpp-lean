import W6Core
/-! Executable comparison of one signed packet with an aligned shared sheet. -/
namespace Signed1184.Layout
set_option autoImplicit false
set_option exponentiation.threshold 1000000

abbrev Cells := ℕ → ℕ
def amount : ℤ := 10^139 / 2^61

def pick (f : Cells) (j i : ℕ) : ℤ :=
  if f j == 0 then 0 else (((f j >>> (63*i)) % 2^63 : ℕ) : ℤ) - 2^62

def peak (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => f 0
  | k+1 => max (f (k+1)) (peak f k)

def short (d e : ℕ) (f : Cells) (j i : ℕ) :=
  if i = 0 then peak (pick f j) (3*(e-d)) else pick f j (i+3*(e-d))

def encode (bits n : ℕ) (a : ℕ → ℤ) : ℤ :=
  (List.range n).foldr (fun i z ↦ a i + (z <<< bits)) 0
def column (f : Cells) (d e j : ℕ) : ℤ :=
  if f j == 0 then 0 else encode 512 (nx d) (short d e f j)
def sheet (f : Cells) (d e : ℕ) : ℤ :=
  encode (512*nx d) ny (column f d e)
def test (p marker : ℕ) (f : Cells) (d e : ℕ) : Bool :=
  (((p:ℤ) - amount*sheet f d e).toNat &&& marker) == marker

end Signed1184.Layout
#print axioms Signed1184.Layout.test
