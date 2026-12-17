import LightBlock
import HourRows0
import RowJoin01
import TailTarget01
import CacheSecond00
import PriceData0

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch00_341_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 341 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_341 : Covers01 0 matrixRows0 341 348 :=
  of_checked01 (d := 0) (start := 341) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_341_ok

private theorem batch00_348_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 348 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_348 : Covers01 0 matrixRows0 348 355 :=
  of_checked01 (d := 0) (start := 348) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_348_ok

private theorem batch00_355_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 355 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_355 : Covers01 0 matrixRows0 355 362 :=
  of_checked01 (d := 0) (start := 355) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_355_ok

private theorem batch00_362_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 362 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_362 : Covers01 0 matrixRows0 362 369 :=
  of_checked01 (d := 0) (start := 362) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_362_ok

private theorem batch00_369_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 369 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_369 : Covers01 0 matrixRows0 369 376 :=
  of_checked01 (d := 0) (start := 369) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_369_ok

private theorem batch00_376_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 376 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_376 : Covers01 0 matrixRows0 376 383 :=
  of_checked01 (d := 0) (start := 376) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_376_ok

private theorem batch00_383_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 383 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_383 : Covers01 0 matrixRows0 383 390 :=
  of_checked01 (d := 0) (start := 383) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_383_ok

private theorem batch00_390_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 390 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_390 : Covers01 0 matrixRows0 390 397 :=
  of_checked01 (d := 0) (start := 390) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_390_ok

private theorem batch00_397_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 397 2 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_397 : Covers01 0 matrixRows0 397 399 :=
  of_checked01 (d := 0) (start := 397) (n := 2) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_397_ok

theorem rows00_341 : Covers01 0 matrixRows0 341 399 :=
  (join01_rows (join01_rows (join01_rows batch00_341 batch00_348) (join01_rows batch00_355 batch00_362)) (join01_rows (join01_rows batch00_369 batch00_376) (join01_rows batch00_383 (join01_rows batch00_390 batch00_397))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_341
