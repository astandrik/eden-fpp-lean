import RowJoin01
import TailTarget01
import CacheSecond09
import PriceData9

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch09_368_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 368 7 = true := by decide +kernel

private theorem batch09_368 : Covers01 9 matrixRows9 368 375 :=
  of_checked01 (d := 9) (start := 368) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_368_ok

private theorem batch09_375_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 375 7 = true := by decide +kernel

private theorem batch09_375 : Covers01 9 matrixRows9 375 382 :=
  of_checked01 (d := 9) (start := 375) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_375_ok

private theorem batch09_382_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 382 7 = true := by decide +kernel

private theorem batch09_382 : Covers01 9 matrixRows9 382 389 :=
  of_checked01 (d := 9) (start := 382) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_382_ok

private theorem batch09_389_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 389 7 = true := by decide +kernel

private theorem batch09_389 : Covers01 9 matrixRows9 389 396 :=
  of_checked01 (d := 9) (start := 389) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_389_ok

private theorem batch09_396_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 396 7 = true := by decide +kernel

private theorem batch09_396 : Covers01 9 matrixRows9 396 403 :=
  of_checked01 (d := 9) (start := 396) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_396_ok

private theorem batch09_403_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 403 7 = true := by decide +kernel

private theorem batch09_403 : Covers01 9 matrixRows9 403 410 :=
  of_checked01 (d := 9) (start := 403) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_403_ok

private theorem batch09_410_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 410 7 = true := by decide +kernel

private theorem batch09_410 : Covers01 9 matrixRows9 410 417 :=
  of_checked01 (d := 9) (start := 410) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_410_ok

private theorem batch09_417_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 417 7 = true := by decide +kernel

private theorem batch09_417 : Covers01 9 matrixRows9 417 424 :=
  of_checked01 (d := 9) (start := 417) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_417_ok

private theorem batch09_424_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 424 2 = true := by decide +kernel

private theorem batch09_424 : Covers01 9 matrixRows9 424 426 :=
  of_checked01 (d := 9) (start := 424) (n := 2) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_424_ok

theorem rows09_368 : Covers01 9 matrixRows9 368 426 :=
  (join01_rows (join01_rows (join01_rows batch09_368 batch09_375) (join01_rows batch09_382 batch09_389)) (join01_rows (join01_rows batch09_396 batch09_403) (join01_rows batch09_410 (join01_rows batch09_417 batch09_424))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_368
