import TiltImport
import TiltDB
import Zone0000
open EdenMoment
set_option maxHeartbeats 60000000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1400000
theorem reject_zero : test 0 Bundle0000.v0 0 0 = false := by decide +kernel
theorem reject_shift : test 0 Bundle0000.v0 (prices 0) (WideRoute.fill 640 16 (2^640-1)) = false := by decide +kernel
#print axioms reject_zero
#print axioms reject_shift
