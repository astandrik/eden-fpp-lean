import X7Signature
namespace Signed1329.Gate
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem sides : validSides = true := by decide +kernel
theorem joins : validPairs = true := by decide +kernel

theorem permitted {d u v l r : Nat} (hu : u < 11) (hv : v < 11)
    (hl : 13 ≤ l) (hr : 13 ≤ r) (ok : allowed d u v l r) :
    (pairs (min d 4) u v).testBit
      (8*tagAt u ((l-13)/875) (lid l)+tagAt v ((r-13)/875) (lid r)) = true :=
  sig_ok sides joins hu hv hl hr ok

end Signed1329.Gate
#print axioms Signed1329.Gate.sides
#print axioms Signed1329.Gate.joins
#check Signed1329.Gate.permitted
#print axioms Signed1329.Gate.permitted
