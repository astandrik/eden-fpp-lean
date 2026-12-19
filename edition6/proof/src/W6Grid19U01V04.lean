import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key19_01_04 : run 19 1 4 = true := by decide +kernel
theorem key19_01_05 : run 19 1 5 = true := by decide +kernel
theorem key19_01_06 : run 19 1 6 = true := by decide +kernel
theorem key19_01_07 : run 19 1 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key19_01_04
#print axioms Serial1184.Grid.key19_01_05
#print axioms Serial1184.Grid.key19_01_06
#print axioms Serial1184.Grid.key19_01_07
end Serial1184.Grid
