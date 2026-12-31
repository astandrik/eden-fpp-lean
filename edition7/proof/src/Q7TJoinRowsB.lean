import Q7TJoinCore

namespace EdenQuad.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [-6, -2] and gap in [0, 24]. -/
theorem probeB_0_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-6 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeB_0_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-6 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeB_0_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-6 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeB_0_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-6 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeB_1_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-6 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeB_1_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-6 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeB_1_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-6 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeB_1_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-6 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeB_2_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-6 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeB_2_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-6 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeB_2_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-6 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeB_2_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-6 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeB_3_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-6 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeB_3_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-6 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeB_3_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-6 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeB_3_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-6 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeB_4_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-6 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem probeB_4_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-6 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem probeB_4_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-6 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem probeB_4_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-6 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem rowsB : ∀ (u : Msk) (i : Fin 5) (d : Fin 25) (s t : Fin 4),
    Cell u ((-6 : ℤ) + i.val) d.val s t := by
  intro u i
  fin_cases i <;> fin_cases u
  · exact probeB_0_0
  · exact probeB_0_1
  · exact probeB_0_2
  · exact probeB_0_3
  · exact probeB_1_0
  · exact probeB_1_1
  · exact probeB_1_2
  · exact probeB_1_3
  · exact probeB_2_0
  · exact probeB_2_1
  · exact probeB_2_2
  · exact probeB_2_3
  · exact probeB_3_0
  · exact probeB_3_1
  · exact probeB_3_2
  · exact probeB_3_3
  · exact probeB_4_0
  · exact probeB_4_1
  · exact probeB_4_2
  · exact probeB_4_3

end EdenQuad.Paid.Join
#print axioms EdenQuad.Paid.Join.rowsB
