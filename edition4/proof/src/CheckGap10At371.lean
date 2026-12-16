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


private theorem batch10_371_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 371 7 = true := by decide +kernel

private theorem batch10_371 : Covers01 10 matrixRows10 371 378 :=
  of_checked01 (d := 10) (start := 371) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_371_ok

private theorem batch10_378_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 378 7 = true := by decide +kernel

private theorem batch10_378 : Covers01 10 matrixRows10 378 385 :=
  of_checked01 (d := 10) (start := 378) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_378_ok

private theorem batch10_385_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 385 7 = true := by decide +kernel

private theorem batch10_385 : Covers01 10 matrixRows10 385 392 :=
  of_checked01 (d := 10) (start := 385) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_385_ok

private theorem batch10_392_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 392 7 = true := by decide +kernel

private theorem batch10_392 : Covers01 10 matrixRows10 392 399 :=
  of_checked01 (d := 10) (start := 392) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_392_ok

private theorem batch10_399_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 399 7 = true := by decide +kernel

private theorem batch10_399 : Covers01 10 matrixRows10 399 406 :=
  of_checked01 (d := 10) (start := 399) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_399_ok

private theorem batch10_406_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 406 7 = true := by decide +kernel

private theorem batch10_406 : Covers01 10 matrixRows10 406 413 :=
  of_checked01 (d := 10) (start := 406) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_406_ok

private theorem batch10_413_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 413 7 = true := by decide +kernel

private theorem batch10_413 : Covers01 10 matrixRows10 413 420 :=
  of_checked01 (d := 10) (start := 413) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_413_ok

private theorem batch10_420_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 420 7 = true := by decide +kernel

private theorem batch10_420 : Covers01 10 matrixRows10 420 427 :=
  of_checked01 (d := 10) (start := 420) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_420_ok

private theorem batch10_427_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 427 2 = true := by decide +kernel

private theorem batch10_427 : Covers01 10 matrixRows10 427 429 :=
  of_checked01 (d := 10) (start := 427) (n := 2) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_427_ok

theorem rows10_371 : Covers01 10 matrixRows10 371 429 :=
  (join01_rows (join01_rows (join01_rows batch10_371 batch10_378) (join01_rows batch10_385 batch10_392)) (join01_rows (join01_rows batch10_399 batch10_406) (join01_rows batch10_413 (join01_rows batch10_420 batch10_427))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_371
