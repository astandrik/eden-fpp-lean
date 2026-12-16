import RowJoin01
import WindowLink01
import CacheSecond12
import PriceData12

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch12_223_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 223 4 = true := by decide +kernel

private theorem batch12_223 : Covers01 12 matrixRows12 223 227 :=
  of_checked01 (d := 12) (start := 223) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_223_ok

private theorem batch12_227_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 227 4 = true := by decide +kernel

private theorem batch12_227 : Covers01 12 matrixRows12 227 231 :=
  of_checked01 (d := 12) (start := 227) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_227_ok

private theorem batch12_231_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 231 4 = true := by decide +kernel

private theorem batch12_231 : Covers01 12 matrixRows12 231 235 :=
  of_checked01 (d := 12) (start := 231) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_231_ok

private theorem batch12_235_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 235 4 = true := by decide +kernel

private theorem batch12_235 : Covers01 12 matrixRows12 235 239 :=
  of_checked01 (d := 12) (start := 235) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_235_ok

private theorem batch12_239_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 239 4 = true := by decide +kernel

private theorem batch12_239 : Covers01 12 matrixRows12 239 243 :=
  of_checked01 (d := 12) (start := 239) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_239_ok

private theorem batch12_243_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 243 4 = true := by decide +kernel

private theorem batch12_243 : Covers01 12 matrixRows12 243 247 :=
  of_checked01 (d := 12) (start := 243) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_243_ok

private theorem batch12_247_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 247 4 = true := by decide +kernel

private theorem batch12_247 : Covers01 12 matrixRows12 247 251 :=
  of_checked01 (d := 12) (start := 247) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_247_ok

private theorem batch12_251_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 251 4 = true := by decide +kernel

private theorem batch12_251 : Covers01 12 matrixRows12 251 255 :=
  of_checked01 (d := 12) (start := 251) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_251_ok

private theorem batch12_255_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 255 4 = true := by decide +kernel

private theorem batch12_255 : Covers01 12 matrixRows12 255 259 :=
  of_checked01 (d := 12) (start := 255) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_255_ok

private theorem batch12_259_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 259 2 = true := by decide +kernel

private theorem batch12_259 : Covers01 12 matrixRows12 259 261 :=
  of_checked01 (d := 12) (start := 259) (n := 2) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_259_ok

theorem rows12_223 : Covers01 12 matrixRows12 223 261 :=
  (join01_rows (join01_rows (join01_rows batch12_223 batch12_227) (join01_rows batch12_231 (join01_rows batch12_235 batch12_239))) (join01_rows (join01_rows batch12_243 batch12_247) (join01_rows batch12_251 (join01_rows batch12_255 batch12_259))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_223
