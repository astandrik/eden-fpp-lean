import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key00_09_09 : run 0 9 9 = true := by decide +kernel
theorem key00_09_10 : run 0 9 10 = true := by decide +kernel

#print axioms Serial1184.Grid.key00_09_09
#print axioms Serial1184.Grid.key00_09_10
end Serial1184.Grid
