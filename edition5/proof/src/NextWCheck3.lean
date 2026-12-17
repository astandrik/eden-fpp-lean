import NextWRows3
namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem checked_3 :
    checkBand (fun _ => nwRows3) 3 0 78 = true := by decide +kernel
#print axioms checked_3
end Memo897.NextW
