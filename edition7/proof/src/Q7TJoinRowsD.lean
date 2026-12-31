import Q7TJoinCore

namespace EdenQuad.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [3, 6] and gap in [0, 24]. -/
theorem probeD_0_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((3 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeD_0_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((3 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeD_0_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((3 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeD_0_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((3 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeD_1_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((3 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeD_1_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((3 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeD_1_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((3 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeD_1_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((3 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeD_2_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((3 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeD_2_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((3 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeD_2_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((3 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeD_2_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((3 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeD_3_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((3 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeD_3_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((3 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeD_3_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((3 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeD_3_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((3 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem rowsD : ∀ (u : Msk) (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell u ((3 : ℤ) + i.val) d.val s t := by
  intro u i
  fin_cases i <;> fin_cases u
  · exact probeD_0_0
  · exact probeD_0_1
  · exact probeD_0_2
  · exact probeD_0_3
  · exact probeD_1_0
  · exact probeD_1_1
  · exact probeD_1_2
  · exact probeD_1_3
  · exact probeD_2_0
  · exact probeD_2_1
  · exact probeD_2_2
  · exact probeD_2_3
  · exact probeD_3_0
  · exact probeD_3_1
  · exact probeD_3_2
  · exact probeD_3_3

end EdenQuad.Paid.Join
#print axioms EdenQuad.Paid.Join.rowsD
