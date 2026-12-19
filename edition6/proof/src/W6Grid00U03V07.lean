import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key00_03_07 : run 0 3 7 = true := by decide +kernel
theorem key00_03_08 : run 0 3 8 = true := by decide +kernel
theorem key00_03_09 : run 0 3 9 = true := by decide +kernel
theorem key00_03_10 : run 0 3 10 = true := by decide +kernel

#print axioms Serial1184.Grid.key00_03_07
#print axioms Serial1184.Grid.key00_03_08
#print axioms Serial1184.Grid.key00_03_09
#print axioms Serial1184.Grid.key00_03_10
end Serial1184.Grid
