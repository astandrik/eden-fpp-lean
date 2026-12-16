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


private theorem batch12_319_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 319 7 = true := by decide +kernel

private theorem batch12_319 : Covers01 12 matrixRows12 319 326 :=
  of_checked01 (d := 12) (start := 319) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_319_ok

private theorem batch12_326_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 326 7 = true := by decide +kernel

private theorem batch12_326 : Covers01 12 matrixRows12 326 333 :=
  of_checked01 (d := 12) (start := 326) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_326_ok

private theorem batch12_333_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 333 7 = true := by decide +kernel

private theorem batch12_333 : Covers01 12 matrixRows12 333 340 :=
  of_checked01 (d := 12) (start := 333) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_333_ok

private theorem batch12_340_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 340 7 = true := by decide +kernel

private theorem batch12_340 : Covers01 12 matrixRows12 340 347 :=
  of_checked01 (d := 12) (start := 340) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_340_ok

private theorem batch12_347_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 347 7 = true := by decide +kernel

private theorem batch12_347 : Covers01 12 matrixRows12 347 354 :=
  of_checked01 (d := 12) (start := 347) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_347_ok

private theorem batch12_354_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 354 7 = true := by decide +kernel

private theorem batch12_354 : Covers01 12 matrixRows12 354 361 :=
  of_checked01 (d := 12) (start := 354) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_354_ok

private theorem batch12_361_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 361 7 = true := by decide +kernel

private theorem batch12_361 : Covers01 12 matrixRows12 361 368 :=
  of_checked01 (d := 12) (start := 361) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_361_ok

private theorem batch12_368_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 368 7 = true := by decide +kernel

private theorem batch12_368 : Covers01 12 matrixRows12 368 375 :=
  of_checked01 (d := 12) (start := 368) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_368_ok

private theorem batch12_375_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 375 2 = true := by decide +kernel

private theorem batch12_375 : Covers01 12 matrixRows12 375 377 :=
  of_checked01 (d := 12) (start := 375) (n := 2) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_375_ok

theorem rows12_319 : Covers01 12 matrixRows12 319 377 :=
  (join01_rows (join01_rows (join01_rows batch12_319 batch12_326) (join01_rows batch12_333 batch12_340)) (join01_rows (join01_rows batch12_347 batch12_354) (join01_rows batch12_361 (join01_rows batch12_368 batch12_375))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_319
