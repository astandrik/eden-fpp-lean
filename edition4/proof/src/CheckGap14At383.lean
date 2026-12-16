import RowJoin01
import TailTarget01
import CacheSecond14
import PriceData14

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch14_383_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 383 7 = true := by decide +kernel

private theorem batch14_383 : Covers01 14 matrixRows14 383 390 :=
  of_checked01 (d := 14) (start := 383) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_383_ok

private theorem batch14_390_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 390 7 = true := by decide +kernel

private theorem batch14_390 : Covers01 14 matrixRows14 390 397 :=
  of_checked01 (d := 14) (start := 390) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_390_ok

private theorem batch14_397_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 397 7 = true := by decide +kernel

private theorem batch14_397 : Covers01 14 matrixRows14 397 404 :=
  of_checked01 (d := 14) (start := 397) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_397_ok

private theorem batch14_404_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 404 7 = true := by decide +kernel

private theorem batch14_404 : Covers01 14 matrixRows14 404 411 :=
  of_checked01 (d := 14) (start := 404) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_404_ok

private theorem batch14_411_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 411 7 = true := by decide +kernel

private theorem batch14_411 : Covers01 14 matrixRows14 411 418 :=
  of_checked01 (d := 14) (start := 411) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_411_ok

private theorem batch14_418_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 418 7 = true := by decide +kernel

private theorem batch14_418 : Covers01 14 matrixRows14 418 425 :=
  of_checked01 (d := 14) (start := 418) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_418_ok

private theorem batch14_425_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 425 7 = true := by decide +kernel

private theorem batch14_425 : Covers01 14 matrixRows14 425 432 :=
  of_checked01 (d := 14) (start := 425) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_425_ok

private theorem batch14_432_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 432 7 = true := by decide +kernel

private theorem batch14_432 : Covers01 14 matrixRows14 432 439 :=
  of_checked01 (d := 14) (start := 432) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_432_ok

private theorem batch14_439_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 439 2 = true := by decide +kernel

private theorem batch14_439 : Covers01 14 matrixRows14 439 441 :=
  of_checked01 (d := 14) (start := 439) (n := 2) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_439_ok

theorem rows14_383 : Covers01 14 matrixRows14 383 441 :=
  (join01_rows (join01_rows (join01_rows batch14_383 batch14_390) (join01_rows batch14_397 batch14_404)) (join01_rows (join01_rows batch14_411 batch14_418) (join01_rows batch14_425 (join01_rows batch14_432 batch14_439))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_383
