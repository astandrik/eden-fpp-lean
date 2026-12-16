import Abstract40
import G01Law
import JoinData01
import SkewData01
import FluxData01

/-! There are no assumptions on the two price tables except antisymmetry.
The concrete velocity follows from the two boundary values of the current. -/
noncomputable section
namespace EdenForty
open Mixture
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 8192

def v01 : ℝ := (speedInt01 : ℝ) / 10^26

def j01 (a b : Atm) : ℝ := (fluxInt01 a b : ℝ) / 10^52

def s01 (i : ℤ) (a b : Atm) : ℝ := (correction01 i a b : ℝ) / 10^78

def current01 (a b : Atm) : ℝ := v01 + j01 a b

def edge01 (i : ℤ) (a b : Atm) : ℝ :=
  2 * inc g01 join01 i (i+1) a b + s01 i a b -
    (act (g01 i b) (j01 a) + act (g01 i a) (j01 b))

theorem v01_eq :
    v01 = (31229839552527077053319957 : ℝ) / 12500000000000000000000000 := by
  norm_num [v01, speedInt01]

theorem v01_le : v01 ≤ 2498388 / 1000000 := by
  rw [v01_eq]
  norm_num

theorem fluxInt01_skew (a b : Atm) : fluxInt01 b a = -fluxInt01 a b := by
  have diag : ∀ s t : Fin 4, topFlux01 0 t s = -topFlux01 0 s t := by decide +kernel
  rcases a with _ | ⟨x,s⟩ <;> rcases b with _ | ⟨y,t⟩
  · simp [fluxInt01]
  · simp [fluxInt01]
  · simp [fluxInt01]
  rcases lt_trichotomy x y with h | h | h
  · simp only [fluxInt01, h, not_lt.mpr h.le, ↓reduceIte]
  · subst y
    simp only [fluxInt01, lt_self_iff_false, ↓reduceIte, sub_self]
    exact diag s t
  · simp only [fluxInt01, h, not_lt.mpr h.le, ↓reduceIte, neg_neg]

theorem j01_skew (a b : Atm) : j01 b a = -j01 a b := by
  rw [j01, j01, fluxInt01_skew a b, Int.cast_neg, neg_div]

theorem correction01_skew (i : ℤ) (a b : Atm) :
    correction01 i b a = -correction01 i a b := by
  simp only [correction01]
  generalize slot01 i a = x
  generalize slot01 i b = y
  split_ifs <;> first | rfl | exact (neg_neg _).symm | exact (neg_zero).symm | omega

theorem s01_skew (i : ℤ) (a b : Atm) : s01 i b a = -s01 i a b := by
  rw [s01, s01, correction01_skew, Int.cast_neg, neg_div]

theorem current01_start (x : Pt) : current01 none (some x) = 2 * v01 := by
  norm_num [current01, j01, fluxInt01, fluxCap01, v01, speedInt01]

theorem current01_stop (x : Pt) : current01 (some x) none = 0 := by
  norm_num [current01, j01, fluxInt01, fluxCap01, v01, speedInt01]

theorem current01_move (i : ℤ) (a b : Atm) :
    act (g01 i b) (current01 a) - act (g01 i a) (fun x ↦ current01 x b) =
    act (g01 i b) (j01 a) + act (g01 i a) (j01 b) := by
  have u : (fun x ↦ current01 x b) = fun x ↦ v01 + (-1) * j01 b x := by
    funext x
    rw [current01, j01_skew b x, neg_one_mul]
  rw [u, show current01 a = (fun x ↦ v01 + j01 a x) from rfl,
    act_add, act_add, act_const growth01, act_const growth01, act_mul]
  ring

theorem accounting01 (glue : Glue g01 join01) :
    Accounting g01 join01 current01 edge01 v01 where
  start := current01_start
  stop := current01_stop
  split := by
    intro i a b
    have e : inc g01 join01 i (i+1) b a = inc g01 join01 i (i+1) a b := by
      unfold inc
      rw [glue.step (i+1) b a, glue.step i b a]
    rw [edge01, edge01, e, s01_skew i a b, current01_move]
    ring

end EdenForty
#print axioms EdenForty.accounting01
#print axioms EdenForty.v01_le
