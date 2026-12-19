import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key17_10_04 : run 17 10 4 = true := by decide +kernel
theorem key17_10_05 : run 17 10 5 = true := by decide +kernel
theorem key17_10_06 : run 17 10 6 = true := by decide +kernel
theorem key17_10_07 : run 17 10 7 = true := by decide +kernel

#print axioms Serial1184.Grid.key17_10_04
#print axioms Serial1184.Grid.key17_10_05
#print axioms Serial1184.Grid.key17_10_06
#print axioms Serial1184.Grid.key17_10_07
end Serial1184.Grid
