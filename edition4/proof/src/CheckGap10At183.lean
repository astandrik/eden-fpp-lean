import RowJoin01
import WindowLink01
import CacheSecond10
import PriceData10

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch10_183_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 183 4 = true := by decide +kernel

private theorem batch10_183 : Covers01 10 matrixRows10 183 187 :=
  of_checked01 (d := 10) (start := 183) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_183_ok

private theorem batch10_187_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 187 4 = true := by decide +kernel

private theorem batch10_187 : Covers01 10 matrixRows10 187 191 :=
  of_checked01 (d := 10) (start := 187) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_187_ok

private theorem batch10_191_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 191 4 = true := by decide +kernel

private theorem batch10_191 : Covers01 10 matrixRows10 191 195 :=
  of_checked01 (d := 10) (start := 191) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_191_ok

private theorem batch10_195_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 195 4 = true := by decide +kernel

private theorem batch10_195 : Covers01 10 matrixRows10 195 199 :=
  of_checked01 (d := 10) (start := 195) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_195_ok

private theorem batch10_199_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 199 4 = true := by decide +kernel

private theorem batch10_199 : Covers01 10 matrixRows10 199 203 :=
  of_checked01 (d := 10) (start := 199) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_199_ok

private theorem batch10_203_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 203 4 = true := by decide +kernel

private theorem batch10_203 : Covers01 10 matrixRows10 203 207 :=
  of_checked01 (d := 10) (start := 203) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_203_ok

private theorem batch10_207_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 207 4 = true := by decide +kernel

private theorem batch10_207 : Covers01 10 matrixRows10 207 211 :=
  of_checked01 (d := 10) (start := 207) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_207_ok

private theorem batch10_211_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 211 4 = true := by decide +kernel

private theorem batch10_211 : Covers01 10 matrixRows10 211 215 :=
  of_checked01 (d := 10) (start := 211) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_211_ok

private theorem batch10_215_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 215 4 = true := by decide +kernel

private theorem batch10_215 : Covers01 10 matrixRows10 215 219 :=
  of_checked01 (d := 10) (start := 215) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_215_ok

theorem rows10_183 : Covers01 10 matrixRows10 183 219 :=
  (join01_rows (join01_rows (join01_rows batch10_183 batch10_187) (join01_rows batch10_191 batch10_195)) (join01_rows (join01_rows batch10_199 batch10_203) (join01_rows batch10_207 (join01_rows batch10_211 batch10_215))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_183
