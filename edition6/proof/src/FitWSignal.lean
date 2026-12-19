import FitWallInt
import WallDrift
import Mathlib.Algebra.BigOperators.Finprod

/-! The scalar CDF construction. The coefficient lists consist entirely of
signed integers. Each list average uses the same positive denominator. -/
noncomputable section
namespace EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

abbrev Signal := ℤ → ℝ

def den : ℝ := FittedInt.D
def err : ℝ := (FittedInt.bound:ℝ) / 10^68
def speed : ℝ :=
  (FittedInt.shifts.map (fun a => (a.1:ℝ)*a.2)).sum / den

def blank : Signal := fun _ => 1
def step (h : ℤ) : Signal := fun t => if h ≤ t then 1 else 0
def avg (g : Signal) : ℝ :=
  (FittedInt.law.map (fun a => (a.2:ℝ)*g a.1)).sum / den
def conv (a : Signal) : Signal := fun t => avg (fun j => a (t+j))
def restrict (i : ℤ) (a : Signal) : Signal := fun t => if i ≤ t then a t else 0
def row (i : ℤ) (a : Signal) : Signal := restrict i (conv a)
def message : List ℤ → Signal
  | [] => blank
  | i::is => row i (message is)

def price (hs : List ℤ) : ℝ := ∑ᶠ t, (step 0 t - message hs t)

def comm (i : ℤ) (u v : Signal) (a : ℕ × ℤ) : ℝ :=
  (a.2:ℝ) * ((List.range a.1).map fun j : ℕ =>
    let x := i - (a.1 : ℤ) + j
    let y := i + j
    u x * v y + u y * v x).sum

def skew (i : ℤ) (a b : Signal) (q : ℤ × ℤ × ℤ × ℤ) : ℝ :=
  let x := i+q.1
  let y := i+q.2.1
  q.2.2.1 * (conv a x * conv b y - conv a y * conv b x) +
    q.2.2.2 * (a x * b y - a y * b x)

def edge (i : ℤ) (a b : Signal) : ℝ :=
  2 * conv a i * conv b i + 4 * (FittedInt.terms.map (skew i a b)).sum / den -
    (FittedInt.shifts.map (comm i (conv a) (conv b))).sum / den

def vertical (i j : ℤ) (a b : Signal) : ℝ :=
  ∑ t ∈ Finset.Ico i j, ((j-t : ℤ):ℝ)*conv a t*conv b t

def face (i j : ℤ) (a b : Signal) : ℝ :=
  edge i a (row j b) + 4*vertical i j a (row j b)

def contact (i j : ℤ) (a b : Signal) : ℝ :=
  face i j a b + face j i b a

theorem den_pos : 0 < den := by norm_num [den,FittedInt.D]

theorem support {q : ℤ × ℤ} (h : q ∈ FittedInt.law) :
    -9 ≤ q.1 ∧ q.1 ≤ 9 ∧ 0 ≤ q.2 := by
  have pos : FittedInt.law.all (fun a => decide (-9 ≤ a.1 ∧ a.1 ≤ 9 ∧ 0 ≤ a.2)) = true :=
    by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp pos q h)

theorem small_shift {q : ℕ × ℤ} (h : q ∈ FittedInt.shifts) :
    1 ≤ q.1 ∧ q.1 ≤ 9 := by
  have k : FittedInt.shifts.all (fun a => decide (1 ≤ a.1 ∧ a.1 ≤ 9)) = true :=
    by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp k q h)

theorem small_skew {q : ℤ × ℤ × ℤ × ℤ} (h : q ∈ FittedInt.terms) :
    -3 ≤ q.1 ∧ q.1 ≤ 4 ∧ -3 ≤ q.2.1 ∧ q.2.1 ≤ 4 := by
  have k : FittedInt.terms.all (fun a =>
    decide (-3 ≤ a.1 ∧ a.1 ≤ 4 ∧ -3 ≤ a.2.1 ∧ a.2.1 ≤ 4)) = true :=
    by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp k q h)

theorem speed_exact : speed = 253219500644823747/100000000000000000 := by
  norm_num [speed,FittedInt.shifts,den,FittedInt.D]

theorem speed_le : speed ≤ 2558/1000 := by rw [speed_exact]; norm_num

end EdenFitted
#print axioms EdenFitted.speed_exact
