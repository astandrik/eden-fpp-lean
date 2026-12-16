import RowJoin01
import WindowLink01
import CacheSecond16
import PriceData16

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch16_231_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 231 4 = true := by decide +kernel

private theorem batch16_231 : Covers01 16 matrixRows16 231 235 :=
  of_checked01 (d := 16) (start := 231) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_231_ok

private theorem batch16_235_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 235 4 = true := by decide +kernel

private theorem batch16_235 : Covers01 16 matrixRows16 235 239 :=
  of_checked01 (d := 16) (start := 235) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_235_ok

private theorem batch16_239_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 239 4 = true := by decide +kernel

private theorem batch16_239 : Covers01 16 matrixRows16 239 243 :=
  of_checked01 (d := 16) (start := 239) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_239_ok

private theorem batch16_243_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 243 4 = true := by decide +kernel

private theorem batch16_243 : Covers01 16 matrixRows16 243 247 :=
  of_checked01 (d := 16) (start := 243) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_243_ok

private theorem batch16_247_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 247 4 = true := by decide +kernel

private theorem batch16_247 : Covers01 16 matrixRows16 247 251 :=
  of_checked01 (d := 16) (start := 247) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_247_ok

private theorem batch16_251_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 251 4 = true := by decide +kernel

private theorem batch16_251 : Covers01 16 matrixRows16 251 255 :=
  of_checked01 (d := 16) (start := 251) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_251_ok

private theorem batch16_255_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 255 4 = true := by decide +kernel

private theorem batch16_255 : Covers01 16 matrixRows16 255 259 :=
  of_checked01 (d := 16) (start := 255) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_255_ok

private theorem batch16_259_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 259 4 = true := by decide +kernel

private theorem batch16_259 : Covers01 16 matrixRows16 259 263 :=
  of_checked01 (d := 16) (start := 259) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_259_ok

private theorem batch16_263_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 263 4 = true := by decide +kernel

private theorem batch16_263 : Covers01 16 matrixRows16 263 267 :=
  of_checked01 (d := 16) (start := 263) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_263_ok

private theorem batch16_267_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 267 4 = true := by decide +kernel

private theorem batch16_267 : Covers01 16 matrixRows16 267 271 :=
  of_checked01 (d := 16) (start := 267) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_267_ok

private theorem batch16_271_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 271 2 = true := by decide +kernel

private theorem batch16_271 : Covers01 16 matrixRows16 271 273 :=
  of_checked01 (d := 16) (start := 271) (n := 2) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_271_ok

theorem rows16_231 : Covers01 16 matrixRows16 231 273 :=
  (join01_rows (join01_rows (join01_rows batch16_231 batch16_235) (join01_rows batch16_239 (join01_rows batch16_243 batch16_247))) (join01_rows (join01_rows batch16_251 (join01_rows batch16_255 batch16_259)) (join01_rows batch16_263 (join01_rows batch16_267 batch16_271))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_231
