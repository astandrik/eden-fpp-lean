import JoinCore01

/-! Functions that are affine in the two signed label coordinates. -/
namespace EdenForty
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

def Bal01 (f : Atm → ℝ) : Prop :=
  ∀ t : ℤ, f (some (t,0)) + f (some (t,1)) = f (some (t,2)) + f (some (t,3))

namespace Label

theorem finite_join : ∀ (x : Fin 17) (s : Fin 4),
    joinB01 s 0 ((x.val : ℤ)-8) + joinB01 s 1 ((x.val : ℤ)-8) =
    joinB01 s 2 ((x.val : ℤ)-8) + joinB01 s 3 ((x.val : ℤ)-8) := by
  decide +kernel

theorem join_balanced (s : Fin 4) (d : ℤ) :
    joinB01 s 0 d + joinB01 s 1 d = joinB01 s 2 d + joinB01 s 3 d := by
  by_cases h : 8 < d ∨ d < -8
  · simp only [Join.b_zero _ _ h]
  let u : Fin 17 := ⟨(d+8).toNat, by omega⟩
  have e : (u.val : ℤ)-8 = d := by dsimp [u]; omega
  simpa only [e] using finite_join u s

theorem join_int (a : Atm) (t : ℤ) :
    joinInt01 a (some (t,0)) + joinInt01 a (some (t,1)) =
    joinInt01 a (some (t,2)) + joinInt01 a (some (t,3)) := by
  rcases a with _ | ⟨x,s⟩
  · rfl
  · simp only [joinInt01]
    linarith only [join_balanced s (t-x)]

end Label

theorem bal01_join (a : Atm) : Bal01 (join01 a) := by
  intro t
  simp only [join01, ← add_div, ← Int.cast_add, Label.join_int]

theorem bal01_shift (f : Atm → ℝ) (h : Bal01 f) (i : ℤ) :
    Bal01 (fun a ↦ f (shiftAtm01 i a)) :=
  fun t ↦ h (i+t)

end EdenForty
#print axioms EdenForty.bal01_join
#print axioms EdenForty.bal01_shift
