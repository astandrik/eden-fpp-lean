import RowJoin01
import WindowLink01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_207_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 207 4 = true := by decide +kernel

private theorem batch04_207 : Covers01 4 matrixRows4 207 211 :=
  of_checked01 (d := 4) (start := 207) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_207_ok

private theorem batch04_211_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 211 4 = true := by decide +kernel

private theorem batch04_211 : Covers01 4 matrixRows4 211 215 :=
  of_checked01 (d := 4) (start := 211) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_211_ok

private theorem batch04_215_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 215 4 = true := by decide +kernel

private theorem batch04_215 : Covers01 4 matrixRows4 215 219 :=
  of_checked01 (d := 4) (start := 215) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_215_ok

private theorem batch04_219_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 219 4 = true := by decide +kernel

private theorem batch04_219 : Covers01 4 matrixRows4 219 223 :=
  of_checked01 (d := 4) (start := 219) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_219_ok

private theorem batch04_223_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 223 4 = true := by decide +kernel

private theorem batch04_223 : Covers01 4 matrixRows4 223 227 :=
  of_checked01 (d := 4) (start := 223) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_223_ok

private theorem batch04_227_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 227 4 = true := by decide +kernel

private theorem batch04_227 : Covers01 4 matrixRows4 227 231 :=
  of_checked01 (d := 4) (start := 227) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_227_ok

private theorem batch04_231_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 231 4 = true := by decide +kernel

private theorem batch04_231 : Covers01 4 matrixRows4 231 235 :=
  of_checked01 (d := 4) (start := 231) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_231_ok

private theorem batch04_235_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 235 2 = true := by decide +kernel

private theorem batch04_235 : Covers01 4 matrixRows4 235 237 :=
  of_checked01 (d := 4) (start := 235) (n := 2) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_235_ok

theorem rows04_207 : Covers01 4 matrixRows4 207 237 :=
  (join01_rows (join01_rows (join01_rows batch04_207 batch04_211) (join01_rows batch04_215 batch04_219)) (join01_rows (join01_rows batch04_223 batch04_227) (join01_rows batch04_231 batch04_235)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_207
