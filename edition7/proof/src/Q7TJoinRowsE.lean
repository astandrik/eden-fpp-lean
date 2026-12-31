import Q7TJoinCore

namespace EdenQuad.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [7, 10] and gap in [0, 24]. -/
theorem probeE_0_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((7 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeE_0_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((7 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeE_0_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((7 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeE_0_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((7 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeE_1_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((7 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeE_1_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((7 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeE_1_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((7 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeE_1_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((7 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeE_2_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((7 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeE_2_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((7 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeE_2_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((7 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeE_2_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((7 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeE_3_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((7 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeE_3_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((7 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeE_3_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((7 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeE_3_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((7 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem rowsE : ∀ (u : Msk) (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell u ((7 : ℤ) + i.val) d.val s t := by
  intro u i
  fin_cases i <;> fin_cases u
  · exact probeE_0_0
  · exact probeE_0_1
  · exact probeE_0_2
  · exact probeE_0_3
  · exact probeE_1_0
  · exact probeE_1_1
  · exact probeE_1_2
  · exact probeE_1_3
  · exact probeE_2_0
  · exact probeE_2_1
  · exact probeE_2_2
  · exact probeE_2_3
  · exact probeE_3_0
  · exact probeE_3_1
  · exact probeE_3_2
  · exact probeE_3_3

end EdenQuad.Paid.Join
#print axioms EdenQuad.Paid.Join.rowsE
