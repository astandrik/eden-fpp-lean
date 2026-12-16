import RowJoin01
import TailTarget01
import CacheSecond11
import PriceData11

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch11_374_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 374 7 = true := by decide +kernel

private theorem batch11_374 : Covers01 11 matrixRows11 374 381 :=
  of_checked01 (d := 11) (start := 374) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_374_ok

private theorem batch11_381_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 381 7 = true := by decide +kernel

private theorem batch11_381 : Covers01 11 matrixRows11 381 388 :=
  of_checked01 (d := 11) (start := 381) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_381_ok

private theorem batch11_388_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 388 7 = true := by decide +kernel

private theorem batch11_388 : Covers01 11 matrixRows11 388 395 :=
  of_checked01 (d := 11) (start := 388) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_388_ok

private theorem batch11_395_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 395 7 = true := by decide +kernel

private theorem batch11_395 : Covers01 11 matrixRows11 395 402 :=
  of_checked01 (d := 11) (start := 395) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_395_ok

private theorem batch11_402_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 402 7 = true := by decide +kernel

private theorem batch11_402 : Covers01 11 matrixRows11 402 409 :=
  of_checked01 (d := 11) (start := 402) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_402_ok

private theorem batch11_409_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 409 7 = true := by decide +kernel

private theorem batch11_409 : Covers01 11 matrixRows11 409 416 :=
  of_checked01 (d := 11) (start := 409) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_409_ok

private theorem batch11_416_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 416 7 = true := by decide +kernel

private theorem batch11_416 : Covers01 11 matrixRows11 416 423 :=
  of_checked01 (d := 11) (start := 416) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_416_ok

private theorem batch11_423_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 423 7 = true := by decide +kernel

private theorem batch11_423 : Covers01 11 matrixRows11 423 430 :=
  of_checked01 (d := 11) (start := 423) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_423_ok

private theorem batch11_430_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 430 2 = true := by decide +kernel

private theorem batch11_430 : Covers01 11 matrixRows11 430 432 :=
  of_checked01 (d := 11) (start := 430) (n := 2) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_430_ok

theorem rows11_374 : Covers01 11 matrixRows11 374 432 :=
  (join01_rows (join01_rows (join01_rows batch11_374 batch11_381) (join01_rows batch11_388 batch11_395)) (join01_rows (join01_rows batch11_402 batch11_409) (join01_rows batch11_416 (join01_rows batch11_423 batch11_430))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_374
