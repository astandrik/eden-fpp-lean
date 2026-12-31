import Q7TJoinLift
import Q7TJoinRows

/-! The integer grid, including the two free tails, gives an unconditional join. -/
namespace EdenQuad.Paid

theorem glue : Glue G join01 := Join.of_window Join.window

end EdenQuad.Paid

#check EdenQuad.Paid.glue
#print axioms EdenQuad.Paid.glue
