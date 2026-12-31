import Q7ClipEdge
import Q7ClipGap

/-! Exterior coverage for an arbitrary pair of held rows. The lower plateau
is tied to the row adjacent to an input. The upper zero bound includes the
nine-level shift before evaluating the other face. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 5000000

def side (i j : Row) (a b : Atm) :=
  edge01 i a b + 4 * vertical i j (fun k ↦ inc G join01 i k a b)

theorem side_low (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i.h-29) :
    side i j (some (x,t)) a = side i j none a := by
  unfold side vertical
  dsimp only
  rw [edge_first_low i x t a hx,
    inc_low_left i (repaired i) x t a le_rfl (by omega),
    inc_low_left i ⟨i.h,1⟩ x t a le_rfl (by omega)]
  congr 4
  apply sum_congr rfl
  intro k hk
  obtain ⟨hl,_⟩ := mem_Ioc.mp hk
  rw [inc_low_left i (rise i k) x t a hl.le (by omega)]

theorem vertical_high (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i.h j.h + 31 ≤ x) :
    vertical i j (fun k ↦ inc G join01 i k (some (x,t)) a) = 0 := by
  unfold vertical
  dsimp only
  have z : ∑ k ∈ Ioc i.h j.h,
      (if j.owns k then inc G join01 i (rise i k) (some (x,t)) a else 0) = 0 := by
    apply sum_eq_zero
    intro k hk
    obtain ⟨hl,hu⟩ := mem_Ioc.mp hk
    rw [inc_high_left i (rise i k) x t a hl.le (by simp only [rise]; omega)]
    exact ite_self _
  rw [z,inc_high_left i (repaired i) x t a le_rfl (by simp only [repaired]; omega),
    inc_high_left i ⟨i.h,1⟩ x t a le_rfl (by simp only; omega)]
  ring

theorem side_high_left (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i.h j.h + 31 ≤ x) : side i j (some (x,t)) a = 0 := by
  rw [side,edge_first_high i x t a (by omega),vertical_high i j x t a hx]
  ring

theorem side_high_right (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i.h j.h + 31 ≤ x) : side i j a (some (x,t)) = 0 := by
  rw [side,edge_second_high i x t a (by omega)]
  have rev : (fun k ↦ inc G join01 i k a (some (x,t))) =
      fun k ↦ inc G join01 i k (some (x,t)) a :=
    funext fun _ ↦ inc_symm _ _ _ _
  rw [rev,vertical_high i j x t a hx]
  ring

theorem swap (i j : Row) (a b : Atm) :
    contact G join01 edge01 i j a b = contact G join01 edge01 j i b a := add_comm _ _

theorem contact_first_low (i j : Row) (x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i.h-29) :
    contact G join01 edge01 i j (some (x,t)) b =
      contact G join01 edge01 i j none b := by
  have eq : side i j (some (x,t)) = side i j none :=
    funext fun a ↦ side_low i j x t a hx
  change act (G j b) (side i j (some (x,t))) +
      act (G i (some (x,t))) (side j i b) =
    act (G j b) (side i j none) + act (G i none) (side j i b)
  rw [eq,G_low i x t (by omega)]

theorem contact_second_low (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ j.h-29) :
    contact G join01 edge01 i j a (some (x,t)) =
      contact G join01 edge01 i j a none := by
  rw [swap i j,contact_first_low j i x t a hx,swap j i]

theorem contact_first_high (i j : Row) (x : ℤ) (t : Fin 4) (b : Atm)
    (hx : max i.h j.h + 40 ≤ x) :
    contact G join01 edge01 i j (some (x,t)) b = 0 := by
  have eq : side i j (some (x,t)) = (fun _ ↦ 0) :=
    funext fun a ↦ side_high_left i j x t a (by omega)
  change act (G j b) (side i j (some (x,t))) +
      act (G i (some (x,t))) (side j i b) = 0
  rw [eq,act_const growth,zero_add]
  apply on_row
  intro p hp
  have h := (high_level i x t (by omega) p hp).1
  exact side_high_right j i p.2.1 p.2.2 b (by
    have bound : max j.h i.h + 31 ≤ p.2.1 := by omega
    exact bound)

theorem contact_second_high (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i.h j.h + 40 ≤ x) :
    contact G join01 edge01 i j a (some (x,t)) = 0 := by
  rw [swap i j,contact_first_high j i x t a (by omega)]

theorem contactInt_first_low (i j : Row) (x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i.h-29) :
    contactInt01 i j (some (x,t)) b = contactInt01 i j none b := by
  have h := contact_first_low i j x t b hx
  rw [contact01_eq,contact01_eq] at h
  exact_mod_cast (div_left_inj' cd01_pos.ne').mp h

theorem contactInt_second_low (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ j.h-29) :
    contactInt01 i j a (some (x,t)) = contactInt01 i j a none := by
  have h := contact_second_low i j x t a hx
  rw [contact01_eq,contact01_eq] at h
  exact_mod_cast (div_left_inj' cd01_pos.ne').mp h

theorem contactInt_first_high (i j : Row) (x : ℤ) (t : Fin 4) (b : Atm)
    (hx : max i.h j.h + 40 ≤ x) :
    contactInt01 i j (some (x,t)) b = 0 := by
  have h := contact_first_high i j x t b hx
  rw [contact01_eq,div_eq_iff cd01_pos.ne',zero_mul] at h
  exact_mod_cast h

theorem contactInt_second_high (i j : Row) (x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i.h j.h + 40 ≤ x) :
    contactInt01 i j a (some (x,t)) = 0 := by
  have h := contact_second_high i j x t a hx
  rw [contact01_eq,div_eq_iff cd01_pos.ne',zero_mul] at h
  exact_mod_cast h

end EdenQuad.Clip
#print axioms EdenQuad.Clip.contact_first_low
#print axioms EdenQuad.Clip.contact_first_high
#print axioms EdenQuad.Clip.contactInt_second_low
#print axioms EdenQuad.Clip.contactInt_second_high
