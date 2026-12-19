import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key17_01_08 : run 17 1 8 = true := by decide +kernel
theorem key17_01_09 : run 17 1 9 = true := by decide +kernel
theorem key17_01_10 : run 17 1 10 = true := by decide +kernel

#print axioms Serial1184.Grid.key17_01_08
#print axioms Serial1184.Grid.key17_01_09
#print axioms Serial1184.Grid.key17_01_10
end Serial1184.Grid
