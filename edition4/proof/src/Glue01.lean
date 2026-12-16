import JoinLift01
import JoinRows01

/-! The integer grid, including the two free tails, gives an unconditional join. -/
namespace EdenForty

theorem glue01 : Glue g01 join01 := Join.of_window Join.window

end EdenForty

#check EdenForty.glue01
#print axioms EdenForty.glue01
