import W6BitsGoal

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem key02_02_08 : run 2 2 8 = true := by decide +kernel
theorem key02_02_09 : run 2 2 9 = true := by decide +kernel
theorem key02_02_10 : run 2 2 10 = true := by decide +kernel

#print axioms Serial1184.Grid.key02_02_08
#print axioms Serial1184.Grid.key02_02_09
#print axioms Serial1184.Grid.key02_02_10
end Serial1184.Grid
