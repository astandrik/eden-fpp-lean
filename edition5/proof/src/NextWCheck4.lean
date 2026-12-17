import NextWRows4
namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem checked_4 :
    checkBand (fun _ => nwRows4) 4 0 78 = true := by decide +kernel
#print axioms checked_4
end Memo897.NextW
