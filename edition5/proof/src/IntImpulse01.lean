import Integer01

/-! Oriented integer coordinates. Both differences are taken at twice the
unit-coordinate value, so the final scale of A is 4 times cd01. -/
namespace EdenForty
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 10000

def weightZ01 (f : Atm → ℤ) (t : ℤ) : ℤ := f (some (t,0)) + f (some (t,1))

def impulseZ01 (f : Atm → ℤ) (t : ℤ) (c : ℕ) : ℤ :=
  if c = 0 then weightZ01 f t - weightZ01 f (t+1)
  else if c = 1 then f (some (t,1)) - f (some (t,0))
  else f (some (t,3)) - f (some (t,2))

def diffZ01 (lo : ℤ) (i : ℕ) (f : Atm → ℤ) : ℤ :=
  impulseZ01 f (lo + ↑(i/3)) (i%3)

def matrixZ01 (d i j : ℕ) : ℤ :=
  diffZ01 (-(d : ℤ)-61) i fun a ↦ diffZ01 (-61) j (contactInt01 (-(d : ℤ)) 0 a)

def scaleZ01 : ℤ := 4*cd01

def approxZ01 (d i j : ℕ) : ℤ :=
  (2*2^72 * matrixZ01 d i j + scaleZ01) / (2*scaleZ01)

theorem scaleZ01_eq : scaleZ01 = 16*10^156 := by
  rw [scaleZ01, cd01_eq]
  ring

theorem scaleZ01_pos : 0 < scaleZ01 := by rw [scaleZ01_eq]; norm_num

theorem approxZ01_error (d i j : ℕ) :
    2 * |2^72 * matrixZ01 d i j - scaleZ01 * approxZ01 d i j| ≤ scaleZ01 := by
  have ex (x : ℤ) : 2 * |x| = |2*x| := by
    rw [abs_mul, abs_of_pos (by decide : (0:ℤ) < 2)]
  rw [ex, abs_le]
  have h := scaleZ01_eq
  rw [approxZ01, h]
  have a : (2:ℤ)^72 = 4722366482869645213696 := by decide
  rw [a]
  norm_num
  constructor <;> omega

end EdenForty
#print axioms EdenForty.approxZ01_error
