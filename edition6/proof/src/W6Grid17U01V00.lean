import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key17_01_00 : run 17 1 0 = true := by decide +kernel
theorem key17_01_01 : run 17 1 1 = true := by decide +kernel
theorem key17_01_02 : run 17 1 2 = true := by decide +kernel
theorem key17_01_03 : run 17 1 3 = true := by decide +kernel

#print axioms Serial1184.Grid.key17_01_00
#print axioms Serial1184.Grid.key17_01_01
#print axioms Serial1184.Grid.key17_01_02
#print axioms Serial1184.Grid.key17_01_03
end Serial1184.Grid
