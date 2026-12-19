import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key00_03_03 : run 0 3 3 = true := by decide +kernel
theorem key00_03_04 : run 0 3 4 = true := by decide +kernel
theorem key00_03_05 : run 0 3 5 = true := by decide +kernel
theorem key00_03_06 : run 0 3 6 = true := by decide +kernel

#print axioms Serial1184.Grid.key00_03_03
#print axioms Serial1184.Grid.key00_03_04
#print axioms Serial1184.Grid.key00_03_05
#print axioms Serial1184.Grid.key00_03_06
end Serial1184.Grid
