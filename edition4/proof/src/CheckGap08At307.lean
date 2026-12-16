import RowJoin01
import TailTarget01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_307_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 307 7 = true := by decide +kernel

private theorem batch08_307 : Covers01 8 matrixRows8 307 314 :=
  of_checked01 (d := 8) (start := 307) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_307_ok

private theorem batch08_314_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 314 7 = true := by decide +kernel

private theorem batch08_314 : Covers01 8 matrixRows8 314 321 :=
  of_checked01 (d := 8) (start := 314) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_314_ok

private theorem batch08_321_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 321 7 = true := by decide +kernel

private theorem batch08_321 : Covers01 8 matrixRows8 321 328 :=
  of_checked01 (d := 8) (start := 321) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_321_ok

private theorem batch08_328_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 328 7 = true := by decide +kernel

private theorem batch08_328 : Covers01 8 matrixRows8 328 335 :=
  of_checked01 (d := 8) (start := 328) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_328_ok

private theorem batch08_335_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 335 7 = true := by decide +kernel

private theorem batch08_335 : Covers01 8 matrixRows8 335 342 :=
  of_checked01 (d := 8) (start := 335) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_335_ok

private theorem batch08_342_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 342 7 = true := by decide +kernel

private theorem batch08_342 : Covers01 8 matrixRows8 342 349 :=
  of_checked01 (d := 8) (start := 342) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_342_ok

private theorem batch08_349_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 349 7 = true := by decide +kernel

private theorem batch08_349 : Covers01 8 matrixRows8 349 356 :=
  of_checked01 (d := 8) (start := 349) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_349_ok

private theorem batch08_356_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 356 7 = true := by decide +kernel

private theorem batch08_356 : Covers01 8 matrixRows8 356 363 :=
  of_checked01 (d := 8) (start := 356) (n := 7) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_356_ok

private theorem batch08_363_ok :
    blockCheck01 matrixRows8 (tailTarget 8 secondTable08) 363 2 = true := by decide +kernel

private theorem batch08_363 : Covers01 8 matrixRows8 363 365 :=
  of_checked01 (d := 8) (start := 363) (n := 2) (tailTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_363_ok

theorem rows08_307 : Covers01 8 matrixRows8 307 365 :=
  (join01_rows (join01_rows (join01_rows batch08_307 batch08_314) (join01_rows batch08_321 batch08_328)) (join01_rows (join01_rows batch08_335 batch08_342) (join01_rows batch08_349 (join01_rows batch08_356 batch08_363))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_307
