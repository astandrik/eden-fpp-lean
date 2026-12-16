import RowJoin01
import WindowLink01
import CacheSecond14
import PriceData14

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch14_187_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 187 4 = true := by decide +kernel

private theorem batch14_187 : Covers01 14 matrixRows14 187 191 :=
  of_checked01 (d := 14) (start := 187) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_187_ok

private theorem batch14_191_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 191 4 = true := by decide +kernel

private theorem batch14_191 : Covers01 14 matrixRows14 191 195 :=
  of_checked01 (d := 14) (start := 191) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_191_ok

private theorem batch14_195_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 195 4 = true := by decide +kernel

private theorem batch14_195 : Covers01 14 matrixRows14 195 199 :=
  of_checked01 (d := 14) (start := 195) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_195_ok

private theorem batch14_199_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 199 4 = true := by decide +kernel

private theorem batch14_199 : Covers01 14 matrixRows14 199 203 :=
  of_checked01 (d := 14) (start := 199) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_199_ok

private theorem batch14_203_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 203 4 = true := by decide +kernel

private theorem batch14_203 : Covers01 14 matrixRows14 203 207 :=
  of_checked01 (d := 14) (start := 203) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_203_ok

private theorem batch14_207_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 207 4 = true := by decide +kernel

private theorem batch14_207 : Covers01 14 matrixRows14 207 211 :=
  of_checked01 (d := 14) (start := 207) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_207_ok

private theorem batch14_211_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 211 4 = true := by decide +kernel

private theorem batch14_211 : Covers01 14 matrixRows14 211 215 :=
  of_checked01 (d := 14) (start := 211) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_211_ok

private theorem batch14_215_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 215 4 = true := by decide +kernel

private theorem batch14_215 : Covers01 14 matrixRows14 215 219 :=
  of_checked01 (d := 14) (start := 215) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_215_ok

private theorem batch14_219_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 219 4 = true := by decide +kernel

private theorem batch14_219 : Covers01 14 matrixRows14 219 223 :=
  of_checked01 (d := 14) (start := 219) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_219_ok

private theorem batch14_223_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 223 4 = true := by decide +kernel

private theorem batch14_223 : Covers01 14 matrixRows14 223 227 :=
  of_checked01 (d := 14) (start := 223) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_223_ok

theorem rows14_187 : Covers01 14 matrixRows14 187 227 :=
  (join01_rows (join01_rows (join01_rows batch14_187 batch14_191) (join01_rows batch14_195 (join01_rows batch14_199 batch14_203))) (join01_rows (join01_rows batch14_207 batch14_211) (join01_rows batch14_215 (join01_rows batch14_219 batch14_223))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_187
