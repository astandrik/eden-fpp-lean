import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key00_06_06 : run 0 6 6 = true := by decide +kernel
theorem key00_06_07 : run 0 6 7 = true := by decide +kernel
theorem key00_06_08 : run 0 6 8 = true := by decide +kernel
theorem key00_06_09 : run 0 6 9 = true := by decide +kernel

#print axioms Serial1184.Grid.key00_06_06
#print axioms Serial1184.Grid.key00_06_07
#print axioms Serial1184.Grid.key00_06_08
#print axioms Serial1184.Grid.key00_06_09
end Serial1184.Grid
