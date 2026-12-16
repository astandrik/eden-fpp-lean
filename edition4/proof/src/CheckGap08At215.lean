import RowJoin01
import WindowLink01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_215_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 215 4 = true := by decide +kernel

private theorem batch08_215 : Covers01 8 matrixRows8 215 219 :=
  of_checked01 (d := 8) (start := 215) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_215_ok

private theorem batch08_219_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 219 4 = true := by decide +kernel

private theorem batch08_219 : Covers01 8 matrixRows8 219 223 :=
  of_checked01 (d := 8) (start := 219) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_219_ok

private theorem batch08_223_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 223 4 = true := by decide +kernel

private theorem batch08_223 : Covers01 8 matrixRows8 223 227 :=
  of_checked01 (d := 8) (start := 223) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_223_ok

private theorem batch08_227_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 227 4 = true := by decide +kernel

private theorem batch08_227 : Covers01 8 matrixRows8 227 231 :=
  of_checked01 (d := 8) (start := 227) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_227_ok

private theorem batch08_231_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 231 4 = true := by decide +kernel

private theorem batch08_231 : Covers01 8 matrixRows8 231 235 :=
  of_checked01 (d := 8) (start := 231) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_231_ok

private theorem batch08_235_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 235 4 = true := by decide +kernel

private theorem batch08_235 : Covers01 8 matrixRows8 235 239 :=
  of_checked01 (d := 8) (start := 235) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_235_ok

private theorem batch08_239_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 239 4 = true := by decide +kernel

private theorem batch08_239 : Covers01 8 matrixRows8 239 243 :=
  of_checked01 (d := 8) (start := 239) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_239_ok

private theorem batch08_243_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 243 4 = true := by decide +kernel

private theorem batch08_243 : Covers01 8 matrixRows8 243 247 :=
  of_checked01 (d := 8) (start := 243) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_243_ok

private theorem batch08_247_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 247 2 = true := by decide +kernel

private theorem batch08_247 : Covers01 8 matrixRows8 247 249 :=
  of_checked01 (d := 8) (start := 247) (n := 2) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_247_ok

theorem rows08_215 : Covers01 8 matrixRows8 215 249 :=
  (join01_rows (join01_rows (join01_rows batch08_215 batch08_219) (join01_rows batch08_223 batch08_227)) (join01_rows (join01_rows batch08_231 batch08_235) (join01_rows batch08_239 (join01_rows batch08_243 batch08_247))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_215
