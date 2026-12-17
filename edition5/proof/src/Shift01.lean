import Gap01

/-! Translation and exchange for the open ends and the two exterior messages. -/
noncomputable section
namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

def shiftView01 (s : ℤ) (q : View) : View :=
  q.map fun p ↦ (s+p.1, shiftAtm01 s p.2)

theorem shiftView01_cancel (s : ℤ) (q : View) :
    shiftView01 s (shiftView01 (-s) q) = q := by
  rcases q with _ | ⟨i,a⟩ <;> simp [shiftView01, shiftAtm01_add]

theorem view01_shift (s : ℤ) (q : View) (f : Atm → ℝ) :
    view g01 f (shiftView01 s q) = view g01 (fun a ↦ f (shiftAtm01 s a)) q := by
  rcases q with _ | ⟨i,a⟩
  · rfl
  exact act_g01_shift s i a f

theorem j01_shift (s : ℤ) (a b : Atm) :
    j01 (shiftAtm01 s a) (shiftAtm01 s b) = j01 a b := by
  rcases a with _ | ⟨x,j⟩ <;> rcases b with _ | ⟨y,k⟩ <;>
    simp [j01, fluxInt01, shiftAtm01]

theorem slot01_shift (s i : ℤ) (a : Atm) :
    slot01 (s+i) (shiftAtm01 s a) = slot01 i a := by
  rcases a with _ | ⟨x,j⟩ <;> simp [slot01, shiftAtm01]

theorem s01_shift (s i : ℤ) (a b : Atm) :
    s01 (s+i) (shiftAtm01 s a) (shiftAtm01 s b) = s01 i a b := by
  simp only [s01, correction01, slot01_shift]

theorem edge01_shift (s i : ℤ) (a b : Atm) :
    edge01 (s+i) (shiftAtm01 s a) (shiftAtm01 s b) = edge01 i a b := by
  simp only [edge01, add_assoc s i, inc01_shift, s01_shift, act_g01_shift, j01_shift]

theorem vertical01_shift (s i j : ℤ) (a b : Atm) :
    (∑ k ∈ Ioc (s+i) (s+j), inc g01 join01 (s+i) k (shiftAtm01 s a) (shiftAtm01 s b)) =
      ∑ k ∈ Ioc i j, inc g01 join01 i k a b := by
  symm
  apply sum_bij (fun k _ ↦ s+k)
  · intro k hk
    simpa using hk
  · intro x _ y _ he
    exact add_left_cancel he
  · intro x hx
    refine ⟨x-s, ?_, by omega⟩
    simp only [mem_Ioc] at *
    omega
  · intro x _
    exact (inc01_shift s i x a b).symm

theorem part01_shift (s i j : ℤ) (a b : Atm) :
    part g01 join01 edge01 (s+i) (s+j) (shiftAtm01 s a) (shiftAtm01 s b) =
      part g01 join01 edge01 i j a b := by
  simp only [part, act_g01_shift, edge01_shift, vertical01_shift]

theorem contact01_shift (s i j : ℤ) (a b : Atm) :
    contact g01 join01 edge01 (s+i) (s+j) (shiftAtm01 s a) (shiftAtm01 s b) =
      contact g01 join01 edge01 i j a b := by
  simp only [contact, part01_shift]

def endPrice01 (i : ℤ) (x : View) : ℝ := view g01 (fun a ↦ edge01 i a none) x

def pairPrice01 (i j : ℤ) (x y : View) : ℝ :=
  view g01 (fun a ↦ view g01 (contact g01 join01 edge01 i j a) y) x

theorem pairPrice01_shift (s i j : ℤ) (x y : View) :
    pairPrice01 (s+i) (s+j) (shiftView01 s x) (shiftView01 s y) = pairPrice01 i j x y := by
  simp only [pairPrice01, view01_shift, contact01_shift]

theorem pairPrice01_flip (i j : ℤ) (x y : View) :
    pairPrice01 i j x y = pairPrice01 j i y x := by
  have he (a b : Atm) :
      contact g01 join01 edge01 i j a b = contact g01 join01 edge01 j i b a := by
    rw [contact, contact, add_comm]
  unfold pairPrice01
  have e : contact g01 join01 edge01 i j =
      fun a b ↦ contact g01 join01 edge01 j i b a := funext fun a ↦ funext (he a)
  rw [e]
  rcases x with _ | ⟨i',a⟩ <;> rcases y with _ | ⟨j',b⟩
  · rfl
  · rfl
  · rfl
  exact (act01_flip (g01 j' b) (g01 i' a) (contact g01 join01 edge01 j i)).symm

theorem endPrice01_shift (s i : ℤ) (x : View) :
    endPrice01 (s+i) (shiftView01 s x) = endPrice01 i x := by
  unfold endPrice01
  rw [view01_shift]
  have e (a : Atm) := edge01_shift s i a none
  exact congrArg (fun f ↦ view g01 f x) (funext e)

theorem pairPrice01_gap (i : ℤ) (hi : i ≤ -16) (x y : View) :
    pairPrice01 i 0 x y = pairPrice01 (-16) 0 x y := by
  unfold pairPrice01
  rw [show contact g01 join01 edge01 i 0 = contact g01 join01 edge01 (-16) 0 from
    funext fun a ↦ funext (contact01_gap i hi a)]

end EdenForty
#print axioms EdenForty.contact01_shift
#print axioms EdenForty.pairPrice01_shift
#print axioms EdenForty.pairPrice01_flip
