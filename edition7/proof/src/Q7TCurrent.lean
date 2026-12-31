import Q7TFlux
import Q7TSkew
import Q7TJoinLift
import Q7Expected

/-! There are no assumptions on the two price tables except antisymmetry.
The concrete velocity follows from the two boundary values of the current. -/
noncomputable section
namespace EdenQuad.Paid
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 8192

def v01 : ℝ := (speedInt01 : ℝ) / 10^26

def j01 (a b : Atm) : ℝ := (fluxInt01 a b : ℝ) / 10^52

def s01 (i : Row) (a b : Atm) : ℝ := (correction01 i a b : ℝ) / 10^78

def current01 (a b : Atm) : ℝ := v01 + j01 a b

def edge01 (i : Row) (a b : Atm) : ℝ :=
  2 * inc G join01 i (east i) a b + s01 i a b -
    (act (G i b) (j01 a) + act (G i a) (j01 b))

theorem v01_eq :
    v01 = (248941289575222360000000000 : ℝ) / 10^26 := by norm_num [v01,speedInt01]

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

theorem correction01_skew (i : Row) (a b : Atm) :
    correction01 i b a = -correction01 i a b := by
  simp only [correction01]
  generalize slot01 i.h a = x
  generalize slot01 i.h b = y
  split_ifs <;> first | rfl | exact (neg_neg _).symm | exact (neg_zero).symm | omega

theorem s01_skew (i : Row) (a b : Atm) : s01 i b a = -s01 i a b := by
  rw [s01, s01, correction01_skew, Int.cast_neg, neg_div]

theorem current01_start (x : Pt) : current01 none (some x) = 2 * v01 := by
  norm_num [current01, j01, fluxInt01, fluxCap01, v01, speedInt01]

theorem current01_stop (x : Pt) : current01 (some x) none = 0 := by
  norm_num [current01, j01, fluxInt01, fluxCap01, v01, speedInt01]

theorem current01_move (i : Row) (a b : Atm) :
    act (G i b) (current01 a) - act (G i a) (fun x ↦ current01 x b) =
    act (G i b) (j01 a) + act (G i a) (j01 b) := by
  have u : (fun x ↦ current01 x b) = fun x ↦ v01 + (-1) * j01 b x := by
    funext x
    rw [current01, j01_skew b x, neg_one_mul]
  rw [u, show current01 a = (fun x ↦ v01 + j01 a x) from rfl,
    act_add, act_add, act_const growth, act_const growth, act_mul]
  ring

theorem accounting (glue : Glue G join01) :
    Accounting G join01 current01 edge01 v01 where
  start := current01_start
  stop := current01_stop
  split := by
    intro i a b
    have e : inc G join01 i (east i) b a = inc G join01 i (east i) a b := by
      unfold inc
      rw [glue.step (east i) b a, glue.step i b a]
    rw [edge01, edge01, e, s01_skew i a b, current01_move]
    ring

end EdenQuad.Paid
#print axioms EdenQuad.Paid.accounting
#print axioms EdenQuad.Paid.v01_eq
