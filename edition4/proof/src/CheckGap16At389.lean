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


private theorem batch16_389_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 389 7 = true := by decide +kernel

private theorem batch16_389 : Covers01 16 matrixRows16 389 396 :=
  of_checked01 (d := 16) (start := 389) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_389_ok

private theorem batch16_396_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 396 7 = true := by decide +kernel

private theorem batch16_396 : Covers01 16 matrixRows16 396 403 :=
  of_checked01 (d := 16) (start := 396) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_396_ok

private theorem batch16_403_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 403 7 = true := by decide +kernel

private theorem batch16_403 : Covers01 16 matrixRows16 403 410 :=
  of_checked01 (d := 16) (start := 403) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_403_ok

private theorem batch16_410_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 410 7 = true := by decide +kernel

private theorem batch16_410 : Covers01 16 matrixRows16 410 417 :=
  of_checked01 (d := 16) (start := 410) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_410_ok

private theorem batch16_417_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 417 7 = true := by decide +kernel

private theorem batch16_417 : Covers01 16 matrixRows16 417 424 :=
  of_checked01 (d := 16) (start := 417) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_417_ok

private theorem batch16_424_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 424 7 = true := by decide +kernel

private theorem batch16_424 : Covers01 16 matrixRows16 424 431 :=
  of_checked01 (d := 16) (start := 424) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_424_ok

private theorem batch16_431_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 431 7 = true := by decide +kernel

private theorem batch16_431 : Covers01 16 matrixRows16 431 438 :=
  of_checked01 (d := 16) (start := 431) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_431_ok

private theorem batch16_438_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 438 7 = true := by decide +kernel

private theorem batch16_438 : Covers01 16 matrixRows16 438 445 :=
  of_checked01 (d := 16) (start := 438) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_438_ok

private theorem batch16_445_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 445 2 = true := by decide +kernel

private theorem batch16_445 : Covers01 16 matrixRows16 445 447 :=
  of_checked01 (d := 16) (start := 445) (n := 2) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_445_ok

theorem rows16_389 : Covers01 16 matrixRows16 389 447 :=
  (join01_rows (join01_rows (join01_rows batch16_389 batch16_396) (join01_rows batch16_403 batch16_410)) (join01_rows (join01_rows batch16_417 batch16_424) (join01_rows batch16_431 (join01_rows batch16_438 batch16_445))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_389
