import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key18_09_04 : run 18 9 4 = true := by decide +kernel
theorem key18_09_05 : run 18 9 5 = true := by decide +kernel
theorem key18_09_06 : run 18 9 6 = true := by decide +kernel
theorem key18_09_07 : run 18 9 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key18_09_04
#print axioms Serial1184.Grid.key18_09_05
#print axioms Serial1184.Grid.key18_09_06
#print axioms Serial1184.Grid.key18_09_07
end Serial1184.Grid
