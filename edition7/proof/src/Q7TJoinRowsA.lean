import Q7TJoinCore

namespace EdenQuad.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [-12, -7] and gap in [0, 24]. -/
theorem probeA_0_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-12 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeA_0_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-12 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeA_0_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-12 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeA_0_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-12 : ℤ) + (0 : ℕ)) d.val s t := by decide +kernel

theorem probeA_1_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-12 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeA_1_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-12 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeA_1_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-12 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeA_1_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-12 : ℤ) + (1 : ℕ)) d.val s t := by decide +kernel

theorem probeA_2_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-12 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeA_2_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-12 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeA_2_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-12 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeA_2_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-12 : ℤ) + (2 : ℕ)) d.val s t := by decide +kernel

theorem probeA_3_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-12 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeA_3_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-12 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeA_3_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-12 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeA_3_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-12 : ℤ) + (3 : ℕ)) d.val s t := by decide +kernel

theorem probeA_4_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-12 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem probeA_4_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-12 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem probeA_4_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-12 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem probeA_4_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-12 : ℤ) + (4 : ℕ)) d.val s t := by decide +kernel

theorem probeA_5_0 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-12 : ℤ) + (5 : ℕ)) d.val s t := by decide +kernel

theorem probeA_5_1 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-12 : ℤ) + (5 : ℕ)) d.val s t := by decide +kernel

theorem probeA_5_2 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-12 : ℤ) + (5 : ℕ)) d.val s t := by decide +kernel

theorem probeA_5_3 : ∀ (d : Fin 25) (s t : Fin 4),
    Cell 3 ((-12 : ℤ) + (5 : ℕ)) d.val s t := by decide +kernel

theorem rowsA : ∀ (u : Msk) (i : Fin 6) (d : Fin 25) (s t : Fin 4),
    Cell u ((-12 : ℤ) + i.val) d.val s t := by
  intro u i
  fin_cases i <;> fin_cases u
  · exact probeA_0_0
  · exact probeA_0_1
  · exact probeA_0_2
  · exact probeA_0_3
  · exact probeA_1_0
  · exact probeA_1_1
  · exact probeA_1_2
  · exact probeA_1_3
  · exact probeA_2_0
  · exact probeA_2_1
  · exact probeA_2_2
  · exact probeA_2_3
  · exact probeA_3_0
  · exact probeA_3_1
  · exact probeA_3_2
  · exact probeA_3_3
  · exact probeA_4_0
  · exact probeA_4_1
  · exact probeA_4_2
  · exact probeA_4_3
  · exact probeA_5_0
  · exact probeA_5_1
  · exact probeA_5_2
  · exact probeA_5_3

end EdenQuad.Paid.Join
#print axioms EdenQuad.Paid.Join.rowsA
