import RowJoin01
import TailTarget01
import CacheSecond12
import PriceData12

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch12_377_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 377 7 = true := by decide +kernel

private theorem batch12_377 : Covers01 12 matrixRows12 377 384 :=
  of_checked01 (d := 12) (start := 377) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_377_ok

private theorem batch12_384_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 384 7 = true := by decide +kernel

private theorem batch12_384 : Covers01 12 matrixRows12 384 391 :=
  of_checked01 (d := 12) (start := 384) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_384_ok

private theorem batch12_391_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 391 7 = true := by decide +kernel

private theorem batch12_391 : Covers01 12 matrixRows12 391 398 :=
  of_checked01 (d := 12) (start := 391) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_391_ok

private theorem batch12_398_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 398 7 = true := by decide +kernel

private theorem batch12_398 : Covers01 12 matrixRows12 398 405 :=
  of_checked01 (d := 12) (start := 398) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_398_ok

private theorem batch12_405_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 405 7 = true := by decide +kernel

private theorem batch12_405 : Covers01 12 matrixRows12 405 412 :=
  of_checked01 (d := 12) (start := 405) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_405_ok

private theorem batch12_412_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 412 7 = true := by decide +kernel

private theorem batch12_412 : Covers01 12 matrixRows12 412 419 :=
  of_checked01 (d := 12) (start := 412) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_412_ok

private theorem batch12_419_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 419 7 = true := by decide +kernel

private theorem batch12_419 : Covers01 12 matrixRows12 419 426 :=
  of_checked01 (d := 12) (start := 419) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_419_ok

private theorem batch12_426_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 426 7 = true := by decide +kernel

private theorem batch12_426 : Covers01 12 matrixRows12 426 433 :=
  of_checked01 (d := 12) (start := 426) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_426_ok

private theorem batch12_433_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 433 2 = true := by decide +kernel

private theorem batch12_433 : Covers01 12 matrixRows12 433 435 :=
  of_checked01 (d := 12) (start := 433) (n := 2) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_433_ok

theorem rows12_377 : Covers01 12 matrixRows12 377 435 :=
  (join01_rows (join01_rows (join01_rows batch12_377 batch12_384) (join01_rows batch12_391 batch12_398)) (join01_rows (join01_rows batch12_405 batch12_412) (join01_rows batch12_419 (join01_rows batch12_426 batch12_433))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_377
