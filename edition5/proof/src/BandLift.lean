import LiftRow01
namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
def widen (r : Triple) : ℤ := liftRow01 r
theorem widen_eq (r : Triple) : widen r = liftRow01 r := rfl
end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.widen_eq
#print axioms EdenForty.Packed.shorter_eq
