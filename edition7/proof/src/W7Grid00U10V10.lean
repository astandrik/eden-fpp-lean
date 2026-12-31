import W7BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem key00_10_10 : run 0 10 10 = true := by decide +kernel

#print axioms Serial1329.Grid.key00_10_10
end Serial1329.Grid
