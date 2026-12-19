import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key10_08_00 : run 10 8 0 = true := by decide +kernel
theorem key10_08_01 : run 10 8 1 = true := by decide +kernel
theorem key10_08_02 : run 10 8 2 = true := by decide +kernel
theorem key10_08_03 : run 10 8 3 = true := by decide +kernel

#print axioms Serial1184.Grid.key10_08_00
#print axioms Serial1184.Grid.key10_08_01
#print axioms Serial1184.Grid.key10_08_02
#print axioms Serial1184.Grid.key10_08_03
end Serial1184.Grid
