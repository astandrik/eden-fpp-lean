import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key20_05_00 : run 20 5 0 = true := by decide +kernel
theorem key20_05_01 : run 20 5 1 = true := by decide +kernel
theorem key20_05_02 : run 20 5 2 = true := by decide +kernel
theorem key20_05_03 : run 20 5 3 = true := by decide +kernel

#print axioms Serial1184.Grid.key20_05_00
#print axioms Serial1184.Grid.key20_05_01
#print axioms Serial1184.Grid.key20_05_02
#print axioms Serial1184.Grid.key20_05_03
end Serial1184.Grid
