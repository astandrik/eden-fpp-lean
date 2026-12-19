import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key06_08_04 : run 6 8 4 = true := by decide +kernel
theorem key06_08_05 : run 6 8 5 = true := by decide +kernel
theorem key06_08_06 : run 6 8 6 = true := by decide +kernel
theorem key06_08_07 : run 6 8 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key06_08_04
#print axioms Serial1184.Grid.key06_08_05
#print axioms Serial1184.Grid.key06_08_06
#print axioms Serial1184.Grid.key06_08_07
end Serial1184.Grid
