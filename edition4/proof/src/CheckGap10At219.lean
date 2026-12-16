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


private theorem batch10_219_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 219 4 = true := by decide +kernel

private theorem batch10_219 : Covers01 10 matrixRows10 219 223 :=
  of_checked01 (d := 10) (start := 219) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_219_ok

private theorem batch10_223_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 223 4 = true := by decide +kernel

private theorem batch10_223 : Covers01 10 matrixRows10 223 227 :=
  of_checked01 (d := 10) (start := 223) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_223_ok

private theorem batch10_227_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 227 4 = true := by decide +kernel

private theorem batch10_227 : Covers01 10 matrixRows10 227 231 :=
  of_checked01 (d := 10) (start := 227) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_227_ok

private theorem batch10_231_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 231 4 = true := by decide +kernel

private theorem batch10_231 : Covers01 10 matrixRows10 231 235 :=
  of_checked01 (d := 10) (start := 231) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_231_ok

private theorem batch10_235_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 235 4 = true := by decide +kernel

private theorem batch10_235 : Covers01 10 matrixRows10 235 239 :=
  of_checked01 (d := 10) (start := 235) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_235_ok

private theorem batch10_239_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 239 4 = true := by decide +kernel

private theorem batch10_239 : Covers01 10 matrixRows10 239 243 :=
  of_checked01 (d := 10) (start := 239) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_239_ok

private theorem batch10_243_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 243 4 = true := by decide +kernel

private theorem batch10_243 : Covers01 10 matrixRows10 243 247 :=
  of_checked01 (d := 10) (start := 243) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_243_ok

private theorem batch10_247_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 247 4 = true := by decide +kernel

private theorem batch10_247 : Covers01 10 matrixRows10 247 251 :=
  of_checked01 (d := 10) (start := 247) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_247_ok

private theorem batch10_251_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 251 4 = true := by decide +kernel

private theorem batch10_251 : Covers01 10 matrixRows10 251 255 :=
  of_checked01 (d := 10) (start := 251) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_251_ok

theorem rows10_219 : Covers01 10 matrixRows10 219 255 :=
  (join01_rows (join01_rows (join01_rows batch10_219 batch10_223) (join01_rows batch10_227 batch10_231)) (join01_rows (join01_rows batch10_235 batch10_239) (join01_rows batch10_243 (join01_rows batch10_247 batch10_251))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_219
