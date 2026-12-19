import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key00_01_05 : run 0 1 5 = true := by decide +kernel
theorem key00_01_06 : run 0 1 6 = true := by decide +kernel
theorem key00_01_07 : run 0 1 7 = true := by decide +kernel
theorem key00_01_08 : run 0 1 8 = true := by decide +kernel

#print axioms Serial1184.Grid.key00_01_05
#print axioms Serial1184.Grid.key00_01_06
#print axioms Serial1184.Grid.key00_01_07
#print axioms Serial1184.Grid.key00_01_08
end Serial1184.Grid
