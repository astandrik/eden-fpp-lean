import Position01
import TemplateData01

/-! Kernel verification of the complete 101-to-88 table map. -/

namespace EdenForty
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 120000000

/-- The first four blocks of axis signs are coincident after recentering. -/
def shapeTemplate01 (j : Fin 101) : Fin 88 :=
  ⟨if j.val ≤ 16 then (j.val - 1) / 4 else j.val - 13, by split <;> omega⟩

/-- Place the anchor at the larger of the row height and the input level.
Free rows are already centered at the input. -/
def shapeOffset01 (j : Fin 101) : ℤ :=
  if j.val ≤ 96 then max 0 (shapeLevel01 j) else 0

theorem template01_span (j : Fin 101) :
    shapeOffset01 j - 14 ≤ shapeLo01 j ∧ shapeHi01 j ≤ shapeOffset01 j + 9 := by
  revert j
  decide +kernel

/-- The last test level is the seam at +9. Its hidden components must be zero
even if there is still atomic mass at that level. -/
theorem template01_cells (j : Fin 101) (u : Fin 24) (c : Fin 3) :
    score01 (shape01 j) (fun p ↦
      pos01 (some p) (shapeOffset01 j + ((u.val : ℤ)-14)) c.val) =
    2 * template01 (shapeTemplate01 j) 0 ((u.val : ℤ)-14) c.val := by
  revert j u c
  decide +kernel

end EdenForty

#print axioms EdenForty.template01_span
#print axioms EdenForty.template01_cells
