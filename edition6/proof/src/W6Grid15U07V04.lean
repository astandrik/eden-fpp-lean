import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key15_07_04 : run 15 7 4 = true := by decide +kernel
theorem key15_07_05 : run 15 7 5 = true := by decide +kernel
theorem key15_07_06 : run 15 7 6 = true := by decide +kernel
theorem key15_07_07 : run 15 7 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key15_07_04
#print axioms Serial1184.Grid.key15_07_05
#print axioms Serial1184.Grid.key15_07_06
#print axioms Serial1184.Grid.key15_07_07
end Serial1184.Grid
