import RowJoin01
import TailTarget01
import CacheSecond15
import PriceData15

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch15_270_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 270 7 = true := by decide +kernel

private theorem batch15_270 : Covers01 15 matrixRows15 270 277 :=
  of_checked01 (d := 15) (start := 270) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_270_ok

private theorem batch15_277_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 277 7 = true := by decide +kernel

private theorem batch15_277 : Covers01 15 matrixRows15 277 284 :=
  of_checked01 (d := 15) (start := 277) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_277_ok

private theorem batch15_284_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 284 7 = true := by decide +kernel

private theorem batch15_284 : Covers01 15 matrixRows15 284 291 :=
  of_checked01 (d := 15) (start := 284) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_284_ok

private theorem batch15_291_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 291 7 = true := by decide +kernel

private theorem batch15_291 : Covers01 15 matrixRows15 291 298 :=
  of_checked01 (d := 15) (start := 291) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_291_ok

private theorem batch15_298_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 298 7 = true := by decide +kernel

private theorem batch15_298 : Covers01 15 matrixRows15 298 305 :=
  of_checked01 (d := 15) (start := 298) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_298_ok

private theorem batch15_305_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 305 7 = true := by decide +kernel

private theorem batch15_305 : Covers01 15 matrixRows15 305 312 :=
  of_checked01 (d := 15) (start := 305) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_305_ok

private theorem batch15_312_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 312 7 = true := by decide +kernel

private theorem batch15_312 : Covers01 15 matrixRows15 312 319 :=
  of_checked01 (d := 15) (start := 312) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_312_ok

private theorem batch15_319_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 319 7 = true := by decide +kernel

private theorem batch15_319 : Covers01 15 matrixRows15 319 326 :=
  of_checked01 (d := 15) (start := 319) (n := 7) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_319_ok

private theorem batch15_326_ok :
    blockCheck01 matrixRows15 (tailTarget 15 secondTable15) 326 2 = true := by decide +kernel

private theorem batch15_326 : Covers01 15 matrixRows15 326 328 :=
  of_checked01 (d := 15) (start := 326) (n := 2) (tailTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_326_ok

theorem rows15_270 : Covers01 15 matrixRows15 270 328 :=
  (join01_rows (join01_rows (join01_rows batch15_270 batch15_277) (join01_rows batch15_284 batch15_291)) (join01_rows (join01_rows batch15_298 batch15_305) (join01_rows batch15_312 (join01_rows batch15_319 batch15_326))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_270
