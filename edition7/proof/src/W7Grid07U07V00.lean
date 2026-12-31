import W7BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem key07_07_00 : run 7 7 0 = true := by decide +kernel
theorem key07_07_01 : run 7 7 1 = true := by decide +kernel
theorem key07_07_02 : run 7 7 2 = true := by decide +kernel
theorem key07_07_03 : run 7 7 3 = true := by decide +kernel

#print axioms Serial1329.Grid.key07_07_00
#print axioms Serial1329.Grid.key07_07_01
#print axioms Serial1329.Grid.key07_07_02
#print axioms Serial1329.Grid.key07_07_03
end Serial1329.Grid
