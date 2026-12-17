import SparsePack01
import RowTarget01

/-! The packed right-hand row as a linear form and its first two transposed averages. -/
namespace EdenForty.Packed
open Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

def pulse (x : ℤ) : Terms :=
  [((x,0),1-radix), ((x,1),1+radix), ((x,2),-(radix^2)), ((x,3),radix^2),
   ((x+1,0),-1), ((x+1,1),-1)]

def mass (x w : ℤ) : ℕ → Terms
  | 0 => []
  | n+1 => meld (scaleTerms w (pulse x)) (mass (x+1) (w*radix^3) n)

def poly (x : ℤ) (n : ℕ) (f : Signal) : ℤ :=
  ∑ j ∈ range (3*n), diffZ01 x j f * radix^j

theorem diff_move (x : ℤ) (j : ℕ) (f : Signal) :
    diffZ01 x (3+j) f = diffZ01 (x+1) j f := by
  simp only [diffZ01, show (3+j)/3 = 1+j/3 by omega,
    show (3+j)%3 = j%3 by omega, Nat.cast_add, Nat.cast_one, add_assoc]

theorem pulse_eq (x : ℤ) (f : Signal) :
    total (pulse x) f = ∑ j ∈ range 3, diffZ01 x j f * radix^j := by
  norm_num [pulse, total, Finset.sum_range_succ, diffZ01, impulseZ01, weightZ01]
  ring

theorem poly_next (x : ℤ) (n : ℕ) (f : Signal) :
    poly x (n+1) f = total (pulse x) f + radix^3 * poly (x+1) n f := by
  rw [poly, poly, pulse_eq, show 3*(n+1)=3+3*n by omega, sum_range_add, mul_sum]
  congr 1
  refine sum_congr rfl fun j _ ↦ ?_
  rw [diff_move, pow_add]
  ring

theorem mass_eq (x w : ℤ) (n : ℕ) (f : Signal) :
    total (mass x w n) f = w * poly x n f := by
  induction n generalizing x w with
  | zero => simp [mass, total, poly]
  | succ n ih =>
    rw [mass, meld_eq, scale_eq, ih, poly_next]
    ring

def base : Terms := mass (-61) 1 133
def H : Form := total base

theorem H_eq (f : Signal) : H f = poly (-61) 133 f := by
  rw [H, base, mass_eq, one_mul]

theorem line_as_form (d : ℕ) (a : Atm) :
    lineTarget d a = H (contactInt01 (-(d : ℤ)) 0 a) := by
  rw [H_eq]
  rfl

theorem pulse_low (i x : ℤ) (hx : x+1 ≤ i-12) (f : Signal) :
    total (pulse x) (fun a ↦ run i a f) = 0 := by
  have e (s : Fin 4) : run i (some (x,s)) f = run i none f := by
    rw [run, inc01_raw_low i x s (by omega)]
    rfl
  have e' (s : Fin 4) : run i (some (x+1,s)) f = run i none f := by
    rw [run, inc01_raw_low i (x+1) s hx]
    rfl
  simp only [pulse, total, e, e']
  ring

theorem poly_skip (i x : ℤ) (m n : ℕ) (hx : x+m ≤ i-12) (f : Signal) :
    poly x (m+n) (fun a ↦ run i a f) =
      radix^(3*m) * poly (x+m) n (fun a ↦ run i a f) := by
  induction m generalizing x with
  | zero => simp
  | succ m ih =>
    rw [Nat.succ_add, poly_next, pulse_low i x (by omega), zero_add,
      ih (x+1) (by omega), show 3*m.succ=3+3*m by omega, pow_add,
      show x+(m.succ:ℤ)=x+1+m by omega, mul_assoc]

def right0 : Terms := spread 0 (mass (-12) (radix^147) 84)

theorem right0_eq : push H 0 = total right0 := by
  funext f
  rw [right0, spread_eq]
  unfold push
  rw [mass_eq, H_eq, poly_skip 0 (-61) 49 84 (by decide)]
  rfl

def right2 (i : ℤ) : Terms := spread i right0

theorem right2_eq (i : ℤ) : push (push H 0) i = total (right2 i) := by
  rw [right0_eq]
  funext f
  exact (spread_eq i right0 f).symm

theorem row_formula (d : ℕ) (a : Atm) :
    lineTarget d a =
      assemble (phi (total right0)) (reverseTerm H 0)
        (skew (total right0) (-(d : ℤ))) (psi (total (right2 (-(d : ℤ))))) (-(d : ℤ)) 0 a := by
  rw [line_as_form, contact_identity (h := H) (total_linear base) (-(d : ℤ)) 0 a (by omega)]
  rw [right2_eq, right0_eq]

end EdenForty.Packed
#print axioms EdenForty.Packed.row_formula
