import Integer01

/-! Move the right-hand linear form through a complete oriented contact. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000

abbrev Signal := Atm → ℤ
abbrev Form := Signal → ℤ

structure Linear (h : Form) : Prop where
  add : ∀ f g, h (fun a ↦ f a + g a) = h f + h g
  mul : ∀ (c : ℤ) f, h (fun a ↦ c * f a) = c * h f

theorem Linear.zero {h : Form} (lin : Linear h) : h (fun _ ↦ 0) = 0 := by
  simpa only [zero_mul] using lin.mul 0 (fun _ ↦ 1)

theorem Linear.neg {h : Form} (lin : Linear h) (f : Signal) :
    h (fun a ↦ -f a) = -h f := by
  simpa only [neg_one_mul] using lin.mul (-1) f

theorem Linear.sub {h : Form} (lin : Linear h) (f g : Signal) :
    h (fun a ↦ f a - g a) = h f - h g := by
  simp only [sub_eq_add_neg, lin.add, lin.neg]

def row (r : Row01) (f : Signal) : ℤ := score01 r (fun p ↦ f (some p))

def run (i : ℤ) (a : Atm) : Form := row (raw01 i a)

def push (h : Form) (i : ℤ) : Form := fun f ↦ h (fun a ↦ run i a f)

theorem row_linear (r : Row01) : Linear (row r) := by
  induction r with
  | nil => constructor <;> intros <;> simp [row, score01]
  | cons p r ih =>
    constructor
    · intro f g
      have h := ih.add f g
      simp only [row, score01] at h ⊢
      rw [h]
      ring
    · intro c f
      have h := ih.mul c f
      simp only [row, score01] at h ⊢
      rw [h]
      ring

theorem run_linear (i : ℤ) (a : Atm) : Linear (run i a) := row_linear _

theorem Linear.pushed {h : Form} (lin : Linear h) (i : ℤ) : Linear (push h i) := by
  constructor
  · intro f g
    simp only [Packed.push, (run_linear _ _).add, lin.add]
  · intro c f
    simp only [Packed.push, (run_linear _ _).mul, lin.mul]

theorem Linear.exchange_row {h : Form} (lin : Linear h) (r : Row01) (f : Atm → Signal) :
    h (fun b ↦ row r (fun a ↦ f a b)) = row r (fun a ↦ h (f a)) := by
  induction r with
  | nil => simp only [row, score01, lin.zero]
  | cons p r ih =>
    simp only [row, score01] at ih ⊢
    rw [lin.add, lin.mul, ih]

theorem Linear.exchange {h : Form} (lin : Linear h) (i : ℤ) (a : Atm) (f : Atm → Signal) :
    h (fun b ↦ run i a (fun x ↦ f x b)) = run i a (fun x ↦ h (f x)) :=
  lin.exchange_row _ f

theorem join_step (i : ℤ) (a b : Atm) :
    run i b (joinInt01 a) = run i a (joinInt01 b) := by
  unfold run row
  rw [Join.at_height, Join.at_height]
  exact congrArg _ (Join.at_zero Join.window _ _)

def phi (h : Form) : Signal := fun a ↦ h (joinInt01 a)
def psi (h : Form) : Signal := fun a ↦ h (fluxInt01 a)
def skew (h : Form) (i : ℤ) : Signal := fun a ↦ h (correction01 i a)

theorem Linear.phi_push {h : Form} (lin : Linear h) (i : ℤ) (a : Atm) :
    phi (push h i) a = run i a (phi h) := by
  unfold phi push
  have e (b : Atm) : run i b (joinInt01 a) = run i a (fun p ↦ joinInt01 p b) := by
    rw [join_step i a b]
    exact congrArg _ (funext fun p ↦ Join.int_symm b p)
  simp only [e]
  exact lin.exchange i a joinInt01

def delta (x : Signal) (i k : ℤ) (a : Atm) : ℤ := run k a x - run i a x

theorem Linear.inc {h : Form} (lin : Linear h) (i k : ℤ) (a : Atm) :
    h (incInt01 i k a) = delta (phi h) i k a := by
  change h (fun b ↦ run k b (joinInt01 a) - run i b (joinInt01 a)) = _
  rw [lin.sub]
  exact congrArg₂ (· - ·) (lin.phi_push k a) (lin.phi_push i a)

theorem int_swap (i k : ℤ) (a b : Atm) : incInt01 i k b a = incInt01 i k a b := by
  change run k a (joinInt01 b) - run i a (joinInt01 b) =
    run k b (joinInt01 a) - run i b (joinInt01 a)
  rw [join_step k b a, join_step i b a]

def jumps (x : Signal) (i : ℤ) (a : Atm) : ℕ → ℤ
  | 0 => 0
  | n+1 => jumps x i a n + delta x i (i+n+1) a

theorem Linear.jumps_of {h : Form} (lin : Linear h) (i : ℤ) (a : Atm) (n : ℕ) :
    h (fun b ↦ jumpAux01 i a b n) = jumps (phi h) i a n := by
  induction n with
  | zero => exact lin.zero
  | succ n ih =>
    simp only [jumpAux01, Packed.jumps, lin.add, ih]
    rw [lin.inc]

theorem Linear.flux_swap {h : Form} (lin : Linear h) (i : ℤ) (a : Atm) :
    h (fun b ↦ run i a (fluxInt01 b)) = -run i a (psi h) := by
  have e (b : Atm) : run i a (fluxInt01 b) = -run i a (fun p ↦ fluxInt01 p b) := by
    rw [← (run_linear i a).neg]
    exact congrArg _ (funext fun p ↦ fluxInt01_skew p b)
  simp only [e, lin.neg]
  rw [lin.exchange i a fluxInt01]
  rfl

theorem edge_def (i : ℤ) (a b : Atm) :
    edgeInt01 i a b = 2 * 10^26 * incInt01 i (i+1) a b +
      2 * 10^26 * correction01 i a b - run i b (fluxInt01 a) - run i a (fluxInt01 b) := rfl

theorem Linear.edge {h : Form} (lin : Linear h) (i : ℤ) (a : Atm) :
    h (edgeInt01 i a) =
      2 * 10^26 * delta (phi h) i (i+1) a + 2 * 10^26 * skew h i a -
      psi (push h i) a + run i a (psi h) := by
  have e : edgeInt01 i a = fun b ↦ 2 * 10^26 * incInt01 i (i+1) a b +
      2 * 10^26 * correction01 i a b - run i b (fluxInt01 a) - run i a (fluxInt01 b) := rfl
  rw [e, lin.sub, lin.sub, lin.add, lin.mul, lin.mul, lin.inc, lin.flux_swap, sub_neg_eq_add]
  rfl

def reverseTerm (h : Form) (j : ℤ) (p : Atm) : ℤ :=
  2 * 10^26 * delta (phi h) j (j+1) p - 2 * 10^26 * skew h j p + run j p (psi h)

theorem Linear.reverse_edge {h : Form} (lin : Linear h) (j : ℤ) (p : Atm) :
    h (fun b ↦ edgeInt01 j b p) = reverseTerm h j p - psi (push h j) p := by
  have e : (fun b ↦ edgeInt01 j b p) =
      fun b ↦ edgeInt01 j p b - 4 * 10^26 * correction01 j p b := by
    funext b
    rw [edge_def, edge_def, int_swap j (j+1) p b, correction01_skew j p b]
    ring
  rw [e, lin.sub, lin.mul, lin.edge]
  unfold reverseTerm skew
  ring

theorem Linear.part {h : Form} (lin : Linear h) (i j : ℤ) (a : Atm) :
    h (partInt01 i j a) = push h j (edgeInt01 i a) +
      4 * 10^26 * jumps (phi (push h j)) i a (j-i).toNat := by
  change push h j (fun t ↦ edgeInt01 i a t + 4 * 10^26 * jumpAux01 i a t (j-i).toNat) = _
  rw [(lin.pushed j).add, (lin.pushed j).mul, (lin.pushed j).jumps_of]

theorem Linear.reverse_part {h : Form} (lin : Linear h) (i j : ℤ) (a : Atm) (le : i ≤ j) :
    h (fun b ↦ partInt01 j i b a) =
      run i a (reverseTerm h j) - run i a (psi (push h j)) := by
  have e : (fun b ↦ partInt01 j i b a) = fun b ↦ run i a (fun p ↦ edgeInt01 j b p) := by
    simp only [partInt01, run, row, jumpSum01, show (i-j).toNat = 0 by omega,
      jumpAux01, mul_zero, add_zero]
  rw [e, lin.exchange i a (fun p b ↦ edgeInt01 j b p)]
  simp only [lin.reverse_edge, (run_linear i a).sub]

/-- The two copies of the mixed current have opposite signs. -/
def assemble (x y z u : Signal) (i j : ℤ) (a : Atm) : ℤ :=
  2 * 10^26 * delta x i (i+1) a + 4 * 10^26 * jumps x i a (j-i).toNat +
    2 * 10^26 * z a - u a + run i a y

theorem contact_identity {h : Form} (lin : Linear h) (i j : ℤ) (a : Atm) (le : i ≤ j) :
    h (contactInt01 i j a) =
      assemble (phi (push h j)) (reverseTerm h j)
        (skew (push h j) i) (psi (push (push h j) i)) i j a := by
  unfold contactInt01
  rw [lin.add, lin.part, (lin.pushed j).edge, lin.reverse_part i j a le]
  unfold assemble
  ring

end EdenForty.Packed
#print axioms EdenForty.Packed.contact_identity
