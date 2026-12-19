import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key12_10_04 : run 12 10 4 = true := by decide +kernel
theorem key12_10_05 : run 12 10 5 = true := by decide +kernel
theorem key12_10_06 : run 12 10 6 = true := by decide +kernel
theorem key12_10_07 : run 12 10 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key12_10_04
#print axioms Serial1184.Grid.key12_10_05
#print axioms Serial1184.Grid.key12_10_06
#print axioms Serial1184.Grid.key12_10_07
end Serial1184.Grid
