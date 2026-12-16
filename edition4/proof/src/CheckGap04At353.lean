import RowJoin01
import TailTarget01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_353_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 353 7 = true := by decide +kernel

private theorem batch04_353 : Covers01 4 matrixRows4 353 360 :=
  of_checked01 (d := 4) (start := 353) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_353_ok

private theorem batch04_360_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 360 7 = true := by decide +kernel

private theorem batch04_360 : Covers01 4 matrixRows4 360 367 :=
  of_checked01 (d := 4) (start := 360) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_360_ok

private theorem batch04_367_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 367 7 = true := by decide +kernel

private theorem batch04_367 : Covers01 4 matrixRows4 367 374 :=
  of_checked01 (d := 4) (start := 367) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_367_ok

private theorem batch04_374_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 374 7 = true := by decide +kernel

private theorem batch04_374 : Covers01 4 matrixRows4 374 381 :=
  of_checked01 (d := 4) (start := 374) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_374_ok

private theorem batch04_381_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 381 7 = true := by decide +kernel

private theorem batch04_381 : Covers01 4 matrixRows4 381 388 :=
  of_checked01 (d := 4) (start := 381) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_381_ok

private theorem batch04_388_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 388 7 = true := by decide +kernel

private theorem batch04_388 : Covers01 4 matrixRows4 388 395 :=
  of_checked01 (d := 4) (start := 388) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_388_ok

private theorem batch04_395_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 395 7 = true := by decide +kernel

private theorem batch04_395 : Covers01 4 matrixRows4 395 402 :=
  of_checked01 (d := 4) (start := 395) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_395_ok

private theorem batch04_402_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 402 7 = true := by decide +kernel

private theorem batch04_402 : Covers01 4 matrixRows4 402 409 :=
  of_checked01 (d := 4) (start := 402) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_402_ok

private theorem batch04_409_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 409 2 = true := by decide +kernel

private theorem batch04_409 : Covers01 4 matrixRows4 409 411 :=
  of_checked01 (d := 4) (start := 409) (n := 2) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_409_ok

theorem rows04_353 : Covers01 4 matrixRows4 353 411 :=
  (join01_rows (join01_rows (join01_rows batch04_353 batch04_360) (join01_rows batch04_367 batch04_374)) (join01_rows (join01_rows batch04_381 batch04_388) (join01_rows batch04_395 (join01_rows batch04_402 batch04_409))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_353
