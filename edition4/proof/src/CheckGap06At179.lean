import RowJoin01
import WindowLink01
import CacheSecond06
import PriceData6

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch06_179_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 179 4 = true := by decide +kernel

private theorem batch06_179 : Covers01 6 matrixRows6 179 183 :=
  of_checked01 (d := 6) (start := 179) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_179_ok

private theorem batch06_183_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 183 4 = true := by decide +kernel

private theorem batch06_183 : Covers01 6 matrixRows6 183 187 :=
  of_checked01 (d := 6) (start := 183) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_183_ok

private theorem batch06_187_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 187 4 = true := by decide +kernel

private theorem batch06_187 : Covers01 6 matrixRows6 187 191 :=
  of_checked01 (d := 6) (start := 187) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_187_ok

private theorem batch06_191_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 191 4 = true := by decide +kernel

private theorem batch06_191 : Covers01 6 matrixRows6 191 195 :=
  of_checked01 (d := 6) (start := 191) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_191_ok

private theorem batch06_195_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 195 4 = true := by decide +kernel

private theorem batch06_195 : Covers01 6 matrixRows6 195 199 :=
  of_checked01 (d := 6) (start := 195) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_195_ok

private theorem batch06_199_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 199 4 = true := by decide +kernel

private theorem batch06_199 : Covers01 6 matrixRows6 199 203 :=
  of_checked01 (d := 6) (start := 199) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_199_ok

private theorem batch06_203_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 203 4 = true := by decide +kernel

private theorem batch06_203 : Covers01 6 matrixRows6 203 207 :=
  of_checked01 (d := 6) (start := 203) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_203_ok

private theorem batch06_207_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 207 4 = true := by decide +kernel

private theorem batch06_207 : Covers01 6 matrixRows6 207 211 :=
  of_checked01 (d := 6) (start := 207) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_207_ok

theorem rows06_179 : Covers01 6 matrixRows6 179 211 :=
  (join01_rows (join01_rows (join01_rows batch06_179 batch06_183) (join01_rows batch06_187 batch06_191)) (join01_rows (join01_rows batch06_195 batch06_199) (join01_rows batch06_203 batch06_207)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_179
