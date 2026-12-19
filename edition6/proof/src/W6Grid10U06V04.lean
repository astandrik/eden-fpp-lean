import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key10_06_04 : run 10 6 4 = true := by decide +kernel
theorem key10_06_05 : run 10 6 5 = true := by decide +kernel
theorem key10_06_06 : run 10 6 6 = true := by decide +kernel
theorem key10_06_07 : run 10 6 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key10_06_04
#print axioms Serial1184.Grid.key10_06_05
#print axioms Serial1184.Grid.key10_06_06
#print axioms Serial1184.Grid.key10_06_07
end Serial1184.Grid
