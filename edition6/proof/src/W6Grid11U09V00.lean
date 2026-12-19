import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key11_09_00 : run 11 9 0 = true := by decide +kernel
theorem key11_09_01 : run 11 9 1 = true := by decide +kernel
theorem key11_09_02 : run 11 9 2 = true := by decide +kernel
theorem key11_09_03 : run 11 9 3 = true := by decide +kernel

#print axioms Serial1184.Grid.key11_09_00
#print axioms Serial1184.Grid.key11_09_01
#print axioms Serial1184.Grid.key11_09_02
#print axioms Serial1184.Grid.key11_09_03
end Serial1184.Grid
