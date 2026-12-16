import RowJoin01
import TailTarget01
import CacheSecond13
import PriceData13

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch13_380_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 380 7 = true := by decide +kernel

private theorem batch13_380 : Covers01 13 matrixRows13 380 387 :=
  of_checked01 (d := 13) (start := 380) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_380_ok

private theorem batch13_387_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 387 7 = true := by decide +kernel

private theorem batch13_387 : Covers01 13 matrixRows13 387 394 :=
  of_checked01 (d := 13) (start := 387) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_387_ok

private theorem batch13_394_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 394 7 = true := by decide +kernel

private theorem batch13_394 : Covers01 13 matrixRows13 394 401 :=
  of_checked01 (d := 13) (start := 394) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_394_ok

private theorem batch13_401_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 401 7 = true := by decide +kernel

private theorem batch13_401 : Covers01 13 matrixRows13 401 408 :=
  of_checked01 (d := 13) (start := 401) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_401_ok

private theorem batch13_408_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 408 7 = true := by decide +kernel

private theorem batch13_408 : Covers01 13 matrixRows13 408 415 :=
  of_checked01 (d := 13) (start := 408) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_408_ok

private theorem batch13_415_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 415 7 = true := by decide +kernel

private theorem batch13_415 : Covers01 13 matrixRows13 415 422 :=
  of_checked01 (d := 13) (start := 415) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_415_ok

private theorem batch13_422_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 422 7 = true := by decide +kernel

private theorem batch13_422 : Covers01 13 matrixRows13 422 429 :=
  of_checked01 (d := 13) (start := 422) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_422_ok

private theorem batch13_429_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 429 7 = true := by decide +kernel

private theorem batch13_429 : Covers01 13 matrixRows13 429 436 :=
  of_checked01 (d := 13) (start := 429) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_429_ok

private theorem batch13_436_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 436 2 = true := by decide +kernel

private theorem batch13_436 : Covers01 13 matrixRows13 436 438 :=
  of_checked01 (d := 13) (start := 436) (n := 2) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_436_ok

theorem rows13_380 : Covers01 13 matrixRows13 380 438 :=
  (join01_rows (join01_rows (join01_rows batch13_380 batch13_387) (join01_rows batch13_394 batch13_401)) (join01_rows (join01_rows batch13_408 batch13_415) (join01_rows batch13_422 (join01_rows batch13_429 batch13_436))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_380
