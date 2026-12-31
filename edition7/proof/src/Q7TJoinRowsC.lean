import Q7TJoinCore

namespace EdenQuad.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [-1, 2] and gap in [0, 24]. -/
theorem probeC_0_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-1 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeC_0_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-1 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeC_0_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-1 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeC_0_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-1 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeC_1_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-1 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeC_1_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-1 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeC_1_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-1 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeC_1_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-1 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeC_2_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-1 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeC_2_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-1 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeC_2_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-1 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeC_2_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-1 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeC_3_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-1 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeC_3_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-1 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeC_3_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-1 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeC_3_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-1 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem rowsC : ∀ (u : Msk) (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell u ((-1 : ℤ) + i.val) d.val s t := by
  intro u i
  fin_cases i <;> fin_cases u
  · exact probeC_0_0
  · exact probeC_0_1
  · exact probeC_0_2
  · exact probeC_0_3
  · exact probeC_1_0
  · exact probeC_1_1
  · exact probeC_1_2
  · exact probeC_1_3
  · exact probeC_2_0
  · exact probeC_2_1
  · exact probeC_2_2
  · exact probeC_2_3
  · exact probeC_3_0
  · exact probeC_3_1
  · exact probeC_3_2
  · exact probeC_3_3

end EdenQuad.Paid.Join
#print axioms EdenQuad.Paid.Join.rowsC
