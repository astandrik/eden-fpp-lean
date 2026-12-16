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


private theorem batch06_211_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 211 4 = true := by decide +kernel

private theorem batch06_211 : Covers01 6 matrixRows6 211 215 :=
  of_checked01 (d := 6) (start := 211) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_211_ok

private theorem batch06_215_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 215 4 = true := by decide +kernel

private theorem batch06_215 : Covers01 6 matrixRows6 215 219 :=
  of_checked01 (d := 6) (start := 215) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_215_ok

private theorem batch06_219_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 219 4 = true := by decide +kernel

private theorem batch06_219 : Covers01 6 matrixRows6 219 223 :=
  of_checked01 (d := 6) (start := 219) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_219_ok

private theorem batch06_223_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 223 4 = true := by decide +kernel

private theorem batch06_223 : Covers01 6 matrixRows6 223 227 :=
  of_checked01 (d := 6) (start := 223) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_223_ok

private theorem batch06_227_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 227 4 = true := by decide +kernel

private theorem batch06_227 : Covers01 6 matrixRows6 227 231 :=
  of_checked01 (d := 6) (start := 227) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_227_ok

private theorem batch06_231_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 231 4 = true := by decide +kernel

private theorem batch06_231 : Covers01 6 matrixRows6 231 235 :=
  of_checked01 (d := 6) (start := 231) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_231_ok

private theorem batch06_235_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 235 4 = true := by decide +kernel

private theorem batch06_235 : Covers01 6 matrixRows6 235 239 :=
  of_checked01 (d := 6) (start := 235) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_235_ok

private theorem batch06_239_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 239 4 = true := by decide +kernel

private theorem batch06_239 : Covers01 6 matrixRows6 239 243 :=
  of_checked01 (d := 6) (start := 239) (n := 4) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_239_ok

theorem rows06_211 : Covers01 6 matrixRows6 211 243 :=
  (join01_rows (join01_rows (join01_rows batch06_211 batch06_215) (join01_rows batch06_219 batch06_223)) (join01_rows (join01_rows batch06_227 batch06_231) (join01_rows batch06_235 batch06_239)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_211
