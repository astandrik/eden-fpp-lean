import Q7TJoinCore

namespace EdenQuad.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [11, 13] and gap in [0, 24]. -/
theorem probeF_0_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((11 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeF_0_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((11 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeF_0_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((11 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeF_0_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((11 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeF_1_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((11 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeF_1_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((11 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeF_1_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((11 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeF_1_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((11 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeF_2_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((11 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeF_2_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((11 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeF_2_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((11 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeF_2_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((11 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem rowsF : ∀ (u : Msk) (i : Fin 3) (d : Fin 25) (s t : Fin 4),
    Cell u ((11 : ℤ) + i.val) d.val s t := by
  intro u i
  fin_cases i <;> fin_cases u
  · exact probeF_0_0
  · exact probeF_0_1
  · exact probeF_0_2
  · exact probeF_0_3
  · exact probeF_1_0
  · exact probeF_1_1
  · exact probeF_1_2
  · exact probeF_1_3
  · exact probeF_2_0
  · exact probeF_2_1
  · exact probeF_2_2
  · exact probeF_2_3

end EdenQuad.Paid.Join
#print axioms EdenQuad.Paid.Join.rowsF
