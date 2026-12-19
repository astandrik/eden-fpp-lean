import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key20_04_08 : run 20 4 8 = true := by decide +kernel
theorem key20_04_09 : run 20 4 9 = true := by decide +kernel
theorem key20_04_10 : run 20 4 10 = true := by decide +kernel

#print axioms Serial1184.Grid.key20_04_08
#print axioms Serial1184.Grid.key20_04_09
#print axioms Serial1184.Grid.key20_04_10
end Serial1184.Grid
