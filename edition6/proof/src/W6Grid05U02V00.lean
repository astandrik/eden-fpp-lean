import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key05_02_00 : run 5 2 0 = true := by decide +kernel
theorem key05_02_01 : run 5 2 1 = true := by decide +kernel
theorem key05_02_02 : run 5 2 2 = true := by decide +kernel
theorem key05_02_03 : run 5 2 3 = true := by decide +kernel

#print axioms Serial1184.Grid.key05_02_00
#print axioms Serial1184.Grid.key05_02_01
#print axioms Serial1184.Grid.key05_02_02
#print axioms Serial1184.Grid.key05_02_03
end Serial1184.Grid
