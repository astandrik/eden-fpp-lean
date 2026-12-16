import RowJoin01
import TailTarget01
import CacheSecond10
import PriceData10

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch10_313_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 313 7 = true := by decide +kernel

private theorem batch10_313 : Covers01 10 matrixRows10 313 320 :=
  of_checked01 (d := 10) (start := 313) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_313_ok

private theorem batch10_320_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 320 7 = true := by decide +kernel

private theorem batch10_320 : Covers01 10 matrixRows10 320 327 :=
  of_checked01 (d := 10) (start := 320) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_320_ok

private theorem batch10_327_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 327 7 = true := by decide +kernel

private theorem batch10_327 : Covers01 10 matrixRows10 327 334 :=
  of_checked01 (d := 10) (start := 327) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_327_ok

private theorem batch10_334_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 334 7 = true := by decide +kernel

private theorem batch10_334 : Covers01 10 matrixRows10 334 341 :=
  of_checked01 (d := 10) (start := 334) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_334_ok

private theorem batch10_341_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 341 7 = true := by decide +kernel

private theorem batch10_341 : Covers01 10 matrixRows10 341 348 :=
  of_checked01 (d := 10) (start := 341) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_341_ok

private theorem batch10_348_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 348 7 = true := by decide +kernel

private theorem batch10_348 : Covers01 10 matrixRows10 348 355 :=
  of_checked01 (d := 10) (start := 348) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_348_ok

private theorem batch10_355_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 355 7 = true := by decide +kernel

private theorem batch10_355 : Covers01 10 matrixRows10 355 362 :=
  of_checked01 (d := 10) (start := 355) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_355_ok

private theorem batch10_362_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 362 7 = true := by decide +kernel

private theorem batch10_362 : Covers01 10 matrixRows10 362 369 :=
  of_checked01 (d := 10) (start := 362) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_362_ok

private theorem batch10_369_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 369 2 = true := by decide +kernel

private theorem batch10_369 : Covers01 10 matrixRows10 369 371 :=
  of_checked01 (d := 10) (start := 369) (n := 2) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_369_ok

theorem rows10_313 : Covers01 10 matrixRows10 313 371 :=
  (join01_rows (join01_rows (join01_rows batch10_313 batch10_320) (join01_rows batch10_327 batch10_334)) (join01_rows (join01_rows batch10_341 batch10_348) (join01_rows batch10_355 (join01_rows batch10_362 batch10_369))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_313
