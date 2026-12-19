import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key13_06_00 : run 13 6 0 = true := by decide +kernel
theorem key13_06_01 : run 13 6 1 = true := by decide +kernel
theorem key13_06_02 : run 13 6 2 = true := by decide +kernel
theorem key13_06_03 : run 13 6 3 = true := by decide +kernel

#print axioms Serial1184.Grid.key13_06_00
#print axioms Serial1184.Grid.key13_06_01
#print axioms Serial1184.Grid.key13_06_02
#print axioms Serial1184.Grid.key13_06_03
end Serial1184.Grid
