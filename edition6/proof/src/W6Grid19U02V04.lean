import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key19_02_04 : run 19 2 4 = true := by decide +kernel
theorem key19_02_05 : run 19 2 5 = true := by decide +kernel
theorem key19_02_06 : run 19 2 6 = true := by decide +kernel
theorem key19_02_07 : run 19 2 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key19_02_04
#print axioms Serial1184.Grid.key19_02_05
#print axioms Serial1184.Grid.key19_02_06
#print axioms Serial1184.Grid.key19_02_07
end Serial1184.Grid
