import RowJoin01
import TailTarget01
import CacheSecond16
import PriceData16

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch16_331_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 331 7 = true := by decide +kernel

private theorem batch16_331 : Covers01 16 matrixRows16 331 338 :=
  of_checked01 (d := 16) (start := 331) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_331_ok

private theorem batch16_338_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 338 7 = true := by decide +kernel

private theorem batch16_338 : Covers01 16 matrixRows16 338 345 :=
  of_checked01 (d := 16) (start := 338) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_338_ok

private theorem batch16_345_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 345 7 = true := by decide +kernel

private theorem batch16_345 : Covers01 16 matrixRows16 345 352 :=
  of_checked01 (d := 16) (start := 345) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_345_ok

private theorem batch16_352_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 352 7 = true := by decide +kernel

private theorem batch16_352 : Covers01 16 matrixRows16 352 359 :=
  of_checked01 (d := 16) (start := 352) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_352_ok

private theorem batch16_359_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 359 7 = true := by decide +kernel

private theorem batch16_359 : Covers01 16 matrixRows16 359 366 :=
  of_checked01 (d := 16) (start := 359) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_359_ok

private theorem batch16_366_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 366 7 = true := by decide +kernel

private theorem batch16_366 : Covers01 16 matrixRows16 366 373 :=
  of_checked01 (d := 16) (start := 366) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_366_ok

private theorem batch16_373_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 373 7 = true := by decide +kernel

private theorem batch16_373 : Covers01 16 matrixRows16 373 380 :=
  of_checked01 (d := 16) (start := 373) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_373_ok

private theorem batch16_380_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 380 7 = true := by decide +kernel

private theorem batch16_380 : Covers01 16 matrixRows16 380 387 :=
  of_checked01 (d := 16) (start := 380) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_380_ok

private theorem batch16_387_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 387 2 = true := by decide +kernel

private theorem batch16_387 : Covers01 16 matrixRows16 387 389 :=
  of_checked01 (d := 16) (start := 387) (n := 2) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_387_ok

theorem rows16_331 : Covers01 16 matrixRows16 331 389 :=
  (join01_rows (join01_rows (join01_rows batch16_331 batch16_338) (join01_rows batch16_345 batch16_352)) (join01_rows (join01_rows batch16_359 batch16_366) (join01_rows batch16_373 (join01_rows batch16_380 batch16_387))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_331
