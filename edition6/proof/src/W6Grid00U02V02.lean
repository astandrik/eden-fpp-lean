import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key00_02_02 : run 0 2 2 = true := by decide +kernel
theorem key00_02_03 : run 0 2 3 = true := by decide +kernel
theorem key00_02_04 : run 0 2 4 = true := by decide +kernel
theorem key00_02_05 : run 0 2 5 = true := by decide +kernel

#print axioms Serial1184.Grid.key00_02_02
#print axioms Serial1184.Grid.key00_02_03
#print axioms Serial1184.Grid.key00_02_04
#print axioms Serial1184.Grid.key00_02_05
end Serial1184.Grid
