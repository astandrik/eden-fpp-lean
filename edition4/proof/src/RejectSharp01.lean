import FlatSharp01
import PriceAlignment4

/-! Regression examples outside the theorem. A smaller drift bound can pass
all 96 central rows but fail on the very first free row. The shifted cell
lies at exact equality only with all three components per level. -/
namespace EdenForty.Controls
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 60000

theorem too_small_on_free :
    ((13-4 : ℤ)^2 * 10^6 + 1797267) * den01 <
      10^6 * excess01 (table01 (some (13,3))) := by decide +kernel

theorem passes_all_centers (j : Fin 24) (s : Fin 4) :
    10^6 * excess01 (center01 ((j.val:ℤ)-11) s) ≤
      (10^6 * max ((j.val:ℤ)-11-4) 0 ^ 2 + 1797267) * den01 := by
  revert j s
  decide +kernel

open EdenPrice in
theorem shift_must_count_channels :
    matrix4 (180-36) 152 = 0 ∧
    center16 180 152 = -135 ∧ delta16 180 152 = 135 ∧
    |2*matrix4 (180-36) 152 - center16 180 152| = delta16 180 152 ∧
    delta16 180 152 < |2*matrix4 (180-12) 152 - center16 180 152| := by decide +kernel

end EdenForty.Controls
#print axioms EdenForty.Controls.too_small_on_free
#print axioms EdenForty.Controls.passes_all_centers
#print axioms EdenForty.Controls.shift_must_count_channels
