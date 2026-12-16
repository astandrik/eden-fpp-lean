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


private theorem batch14_325_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 325 7 = true := by decide +kernel

private theorem batch14_325 : Covers01 14 matrixRows14 325 332 :=
  of_checked01 (d := 14) (start := 325) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_325_ok

private theorem batch14_332_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 332 7 = true := by decide +kernel

private theorem batch14_332 : Covers01 14 matrixRows14 332 339 :=
  of_checked01 (d := 14) (start := 332) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_332_ok

private theorem batch14_339_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 339 7 = true := by decide +kernel

private theorem batch14_339 : Covers01 14 matrixRows14 339 346 :=
  of_checked01 (d := 14) (start := 339) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_339_ok

private theorem batch14_346_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 346 7 = true := by decide +kernel

private theorem batch14_346 : Covers01 14 matrixRows14 346 353 :=
  of_checked01 (d := 14) (start := 346) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_346_ok

private theorem batch14_353_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 353 7 = true := by decide +kernel

private theorem batch14_353 : Covers01 14 matrixRows14 353 360 :=
  of_checked01 (d := 14) (start := 353) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_353_ok

private theorem batch14_360_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 360 7 = true := by decide +kernel

private theorem batch14_360 : Covers01 14 matrixRows14 360 367 :=
  of_checked01 (d := 14) (start := 360) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_360_ok

private theorem batch14_367_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 367 7 = true := by decide +kernel

private theorem batch14_367 : Covers01 14 matrixRows14 367 374 :=
  of_checked01 (d := 14) (start := 367) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_367_ok

private theorem batch14_374_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 374 7 = true := by decide +kernel

private theorem batch14_374 : Covers01 14 matrixRows14 374 381 :=
  of_checked01 (d := 14) (start := 374) (n := 7) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_374_ok

private theorem batch14_381_ok :
    blockCheck01 matrixRows14 (tailTarget 14 secondTable14) 381 2 = true := by decide +kernel

private theorem batch14_381 : Covers01 14 matrixRows14 381 383 :=
  of_checked01 (d := 14) (start := 381) (n := 2) (tailTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_381_ok

theorem rows14_325 : Covers01 14 matrixRows14 325 383 :=
  (join01_rows (join01_rows (join01_rows batch14_325 batch14_332) (join01_rows batch14_339 batch14_346)) (join01_rows (join01_rows batch14_353 batch14_360) (join01_rows batch14_367 (join01_rows batch14_374 batch14_381))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_325
