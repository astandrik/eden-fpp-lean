import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key06_10_00 : run 6 10 0 = true := by decide +kernel
theorem key06_10_01 : run 6 10 1 = true := by decide +kernel
theorem key06_10_02 : run 6 10 2 = true := by decide +kernel
theorem key06_10_03 : run 6 10 3 = true := by decide +kernel

#print axioms Serial1184.Grid.key06_10_00
#print axioms Serial1184.Grid.key06_10_01
#print axioms Serial1184.Grid.key06_10_02
#print axioms Serial1184.Grid.key06_10_03
end Serial1184.Grid
