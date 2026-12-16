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


private theorem batch14_227_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 227 4 = true := by decide +kernel

private theorem batch14_227 : Covers01 14 matrixRows14 227 231 :=
  of_checked01 (d := 14) (start := 227) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_227_ok

private theorem batch14_231_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 231 4 = true := by decide +kernel

private theorem batch14_231 : Covers01 14 matrixRows14 231 235 :=
  of_checked01 (d := 14) (start := 231) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_231_ok

private theorem batch14_235_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 235 4 = true := by decide +kernel

private theorem batch14_235 : Covers01 14 matrixRows14 235 239 :=
  of_checked01 (d := 14) (start := 235) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_235_ok

private theorem batch14_239_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 239 4 = true := by decide +kernel

private theorem batch14_239 : Covers01 14 matrixRows14 239 243 :=
  of_checked01 (d := 14) (start := 239) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_239_ok

private theorem batch14_243_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 243 4 = true := by decide +kernel

private theorem batch14_243 : Covers01 14 matrixRows14 243 247 :=
  of_checked01 (d := 14) (start := 243) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_243_ok

private theorem batch14_247_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 247 4 = true := by decide +kernel

private theorem batch14_247 : Covers01 14 matrixRows14 247 251 :=
  of_checked01 (d := 14) (start := 247) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_247_ok

private theorem batch14_251_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 251 4 = true := by decide +kernel

private theorem batch14_251 : Covers01 14 matrixRows14 251 255 :=
  of_checked01 (d := 14) (start := 251) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_251_ok

private theorem batch14_255_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 255 4 = true := by decide +kernel

private theorem batch14_255 : Covers01 14 matrixRows14 255 259 :=
  of_checked01 (d := 14) (start := 255) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_255_ok

private theorem batch14_259_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 259 4 = true := by decide +kernel

private theorem batch14_259 : Covers01 14 matrixRows14 259 263 :=
  of_checked01 (d := 14) (start := 259) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_259_ok

private theorem batch14_263_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 263 4 = true := by decide +kernel

private theorem batch14_263 : Covers01 14 matrixRows14 263 267 :=
  of_checked01 (d := 14) (start := 263) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_263_ok

theorem rows14_227 : Covers01 14 matrixRows14 227 267 :=
  (join01_rows (join01_rows (join01_rows batch14_227 batch14_231) (join01_rows batch14_235 (join01_rows batch14_239 batch14_243))) (join01_rows (join01_rows batch14_247 batch14_251) (join01_rows batch14_255 (join01_rows batch14_259 batch14_263))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_227
