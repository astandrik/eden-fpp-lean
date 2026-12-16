import RowJoin01
import TailTarget01
import CacheSecond07
import PriceData7

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch07_304_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 304 7 = true := by decide +kernel

private theorem batch07_304 : Covers01 7 matrixRows7 304 311 :=
  of_checked01 (d := 7) (start := 304) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_304_ok

private theorem batch07_311_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 311 7 = true := by decide +kernel

private theorem batch07_311 : Covers01 7 matrixRows7 311 318 :=
  of_checked01 (d := 7) (start := 311) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_311_ok

private theorem batch07_318_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 318 7 = true := by decide +kernel

private theorem batch07_318 : Covers01 7 matrixRows7 318 325 :=
  of_checked01 (d := 7) (start := 318) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_318_ok

private theorem batch07_325_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 325 7 = true := by decide +kernel

private theorem batch07_325 : Covers01 7 matrixRows7 325 332 :=
  of_checked01 (d := 7) (start := 325) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_325_ok

private theorem batch07_332_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 332 7 = true := by decide +kernel

private theorem batch07_332 : Covers01 7 matrixRows7 332 339 :=
  of_checked01 (d := 7) (start := 332) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_332_ok

private theorem batch07_339_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 339 7 = true := by decide +kernel

private theorem batch07_339 : Covers01 7 matrixRows7 339 346 :=
  of_checked01 (d := 7) (start := 339) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_339_ok

private theorem batch07_346_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 346 7 = true := by decide +kernel

private theorem batch07_346 : Covers01 7 matrixRows7 346 353 :=
  of_checked01 (d := 7) (start := 346) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_346_ok

private theorem batch07_353_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 353 7 = true := by decide +kernel

private theorem batch07_353 : Covers01 7 matrixRows7 353 360 :=
  of_checked01 (d := 7) (start := 353) (n := 7) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_353_ok

private theorem batch07_360_ok :
    blockCheck01 matrixRows7 (tailTarget 7 secondTable07) 360 2 = true := by decide +kernel

private theorem batch07_360 : Covers01 7 matrixRows7 360 362 :=
  of_checked01 (d := 7) (start := 360) (n := 2) (tailTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_360_ok

theorem rows07_304 : Covers01 7 matrixRows7 304 362 :=
  (join01_rows (join01_rows (join01_rows batch07_304 batch07_311) (join01_rows batch07_318 batch07_325)) (join01_rows (join01_rows batch07_332 batch07_339) (join01_rows batch07_346 (join01_rows batch07_353 batch07_360))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_304
