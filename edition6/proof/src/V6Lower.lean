import SepLower
import TriLazyLower

/-! The evidence for every local sign is supplied to the same shift law.
The two inequalities below refer to the actual axial passage constant. -/
namespace EdenSix
set_option autoImplicit false

theorem covered : EdenTri.GridFee.Windows :=
  EdenTri.GridFee.checked EdenTri.GridFee.all_checked

theorem lower : (401430268786:ℝ)/10^12 ≤ EdenAxis.mu :=
  EdenTri.LazyHeat.lower covered

theorem lower_requested : (401401002706:ℝ)/10^12 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num) lower

theorem lower_strict : (40143:ℝ)/10^5 < EdenAxis.mu :=
  lt_of_lt_of_le (by norm_num) lower

end EdenSix

#check EdenSix.lower
#check EdenSix.lower_requested
#check EdenSix.lower_strict
#print axioms EdenSix.covered
#print axioms EdenSix.lower
#print axioms EdenSix.lower_requested
#print axioms EdenSix.lower_strict
