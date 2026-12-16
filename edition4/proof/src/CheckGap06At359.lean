import RowJoin01
import TailTarget01
import CacheSecond06
import PriceData6

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch06_359_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 359 7 = true := by decide +kernel

private theorem batch06_359 : Covers01 6 matrixRows6 359 366 :=
  of_checked01 (d := 6) (start := 359) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_359_ok

private theorem batch06_366_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 366 7 = true := by decide +kernel

private theorem batch06_366 : Covers01 6 matrixRows6 366 373 :=
  of_checked01 (d := 6) (start := 366) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_366_ok

private theorem batch06_373_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 373 7 = true := by decide +kernel

private theorem batch06_373 : Covers01 6 matrixRows6 373 380 :=
  of_checked01 (d := 6) (start := 373) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_373_ok

private theorem batch06_380_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 380 7 = true := by decide +kernel

private theorem batch06_380 : Covers01 6 matrixRows6 380 387 :=
  of_checked01 (d := 6) (start := 380) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_380_ok

private theorem batch06_387_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 387 7 = true := by decide +kernel

private theorem batch06_387 : Covers01 6 matrixRows6 387 394 :=
  of_checked01 (d := 6) (start := 387) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_387_ok

private theorem batch06_394_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 394 7 = true := by decide +kernel

private theorem batch06_394 : Covers01 6 matrixRows6 394 401 :=
  of_checked01 (d := 6) (start := 394) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_394_ok

private theorem batch06_401_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 401 7 = true := by decide +kernel

private theorem batch06_401 : Covers01 6 matrixRows6 401 408 :=
  of_checked01 (d := 6) (start := 401) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_401_ok

private theorem batch06_408_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 408 7 = true := by decide +kernel

private theorem batch06_408 : Covers01 6 matrixRows6 408 415 :=
  of_checked01 (d := 6) (start := 408) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_408_ok

private theorem batch06_415_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 415 2 = true := by decide +kernel

private theorem batch06_415 : Covers01 6 matrixRows6 415 417 :=
  of_checked01 (d := 6) (start := 415) (n := 2) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_415_ok

theorem rows06_359 : Covers01 6 matrixRows6 359 417 :=
  (join01_rows (join01_rows (join01_rows batch06_359 batch06_366) (join01_rows batch06_373 batch06_380)) (join01_rows (join01_rows batch06_387 batch06_394) (join01_rows batch06_401 (join01_rows batch06_408 batch06_415))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_359
