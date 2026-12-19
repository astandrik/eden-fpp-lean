import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key20_06_04 : run 20 6 4 = true := by decide +kernel
theorem key20_06_05 : run 20 6 5 = true := by decide +kernel
theorem key20_06_06 : run 20 6 6 = true := by decide +kernel
theorem key20_06_07 : run 20 6 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key20_06_04
#print axioms Serial1184.Grid.key20_06_05
#print axioms Serial1184.Grid.key20_06_06
#print axioms Serial1184.Grid.key20_06_07
end Serial1184.Grid
