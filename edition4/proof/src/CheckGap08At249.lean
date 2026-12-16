import RowJoin01
import TailTarget01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_249_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 249 7 = true := by decide +kernel

private theorem batch08_249 : Covers01 8 matrixRows8 249 256 :=
  of_checked01 (d := 8) (start := 249) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_249_ok

private theorem batch08_256_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 256 7 = true := by decide +kernel

private theorem batch08_256 : Covers01 8 matrixRows8 256 263 :=
  of_checked01 (d := 8) (start := 256) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_256_ok

private theorem batch08_263_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 263 7 = true := by decide +kernel

private theorem batch08_263 : Covers01 8 matrixRows8 263 270 :=
  of_checked01 (d := 8) (start := 263) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_263_ok

private theorem batch08_270_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 270 7 = true := by decide +kernel

private theorem batch08_270 : Covers01 8 matrixRows8 270 277 :=
  of_checked01 (d := 8) (start := 270) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_270_ok

private theorem batch08_277_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 277 7 = true := by decide +kernel

private theorem batch08_277 : Covers01 8 matrixRows8 277 284 :=
  of_checked01 (d := 8) (start := 277) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_277_ok

private theorem batch08_284_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 284 7 = true := by decide +kernel

private theorem batch08_284 : Covers01 8 matrixRows8 284 291 :=
  of_checked01 (d := 8) (start := 284) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_284_ok

private theorem batch08_291_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 291 7 = true := by decide +kernel

private theorem batch08_291 : Covers01 8 matrixRows8 291 298 :=
  of_checked01 (d := 8) (start := 291) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_291_ok

private theorem batch08_298_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 298 7 = true := by decide +kernel

private theorem batch08_298 : Covers01 8 matrixRows8 298 305 :=
  of_checked01 (d := 8) (start := 298) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_298_ok

private theorem batch08_305_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 305 2 = true := by decide +kernel

private theorem batch08_305 : Covers01 8 matrixRows8 305 307 :=
  of_checked01 (d := 8) (start := 305) (n := 2) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_305_ok

theorem rows08_249 : Covers01 8 matrixRows8 249 307 :=
  (join01_rows (join01_rows (join01_rows batch08_249 batch08_256) (join01_rows batch08_263 batch08_270)) (join01_rows (join01_rows batch08_277 batch08_284) (join01_rows batch08_291 (join01_rows batch08_298 batch08_305))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_249
