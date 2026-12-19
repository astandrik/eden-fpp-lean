import TrJoinLift
import TrJoinRows

/-! The integer grid, including the two free tails, gives an unconditional join. -/
namespace EdenTri.Paid

theorem glue : Glue G join01 := Join.of_window Join.window

end EdenTri.Paid

#check EdenTri.Paid.glue
#print axioms EdenTri.Paid.glue
