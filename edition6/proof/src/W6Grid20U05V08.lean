import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key20_05_08 : run 20 5 8 = true := by decide +kernel
theorem key20_05_09 : run 20 5 9 = true := by decide +kernel
theorem key20_05_10 : run 20 5 10 = true := by decide +kernel

#print axioms Serial1184.Grid.key20_05_08
#print axioms Serial1184.Grid.key20_05_09
#print axioms Serial1184.Grid.key20_05_10
end Serial1184.Grid
