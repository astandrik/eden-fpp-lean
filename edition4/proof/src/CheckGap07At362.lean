import RowJoin01
import TailTarget01
import CacheSecond07
import PriceData7

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch07_362_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 362 7 = true := by decide +kernel

private theorem batch07_362 : Covers01 7 matrixRows7 362 369 :=
  of_checked01 (d := 7) (start := 362) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_362_ok

private theorem batch07_369_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 369 7 = true := by decide +kernel

private theorem batch07_369 : Covers01 7 matrixRows7 369 376 :=
  of_checked01 (d := 7) (start := 369) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_369_ok

private theorem batch07_376_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 376 7 = true := by decide +kernel

private theorem batch07_376 : Covers01 7 matrixRows7 376 383 :=
  of_checked01 (d := 7) (start := 376) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_376_ok

private theorem batch07_383_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 383 7 = true := by decide +kernel

private theorem batch07_383 : Covers01 7 matrixRows7 383 390 :=
  of_checked01 (d := 7) (start := 383) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_383_ok

private theorem batch07_390_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 390 7 = true := by decide +kernel

private theorem batch07_390 : Covers01 7 matrixRows7 390 397 :=
  of_checked01 (d := 7) (start := 390) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_390_ok

private theorem batch07_397_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 397 7 = true := by decide +kernel

private theorem batch07_397 : Covers01 7 matrixRows7 397 404 :=
  of_checked01 (d := 7) (start := 397) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_397_ok

private theorem batch07_404_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 404 7 = true := by decide +kernel

private theorem batch07_404 : Covers01 7 matrixRows7 404 411 :=
  of_checked01 (d := 7) (start := 404) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_404_ok

private theorem batch07_411_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 411 7 = true := by decide +kernel

private theorem batch07_411 : Covers01 7 matrixRows7 411 418 :=
  of_checked01 (d := 7) (start := 411) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_411_ok

private theorem batch07_418_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 418 2 = true := by decide +kernel

private theorem batch07_418 : Covers01 7 matrixRows7 418 420 :=
  of_checked01 (d := 7) (start := 418) (n := 2) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_418_ok

theorem rows07_362 : Covers01 7 matrixRows7 362 420 :=
  (join01_rows (join01_rows (join01_rows batch07_362 batch07_369) (join01_rows batch07_376 batch07_383)) (join01_rows (join01_rows batch07_390 batch07_397) (join01_rows batch07_404 (join01_rows batch07_411 batch07_418))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_362
