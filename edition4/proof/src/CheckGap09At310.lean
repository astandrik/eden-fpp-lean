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


private theorem batch09_310_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 310 7 = true := by decide +kernel

private theorem batch09_310 : Covers01 9 matrixRows9 310 317 :=
  of_checked01 (d := 9) (start := 310) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_310_ok

private theorem batch09_317_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 317 7 = true := by decide +kernel

private theorem batch09_317 : Covers01 9 matrixRows9 317 324 :=
  of_checked01 (d := 9) (start := 317) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_317_ok

private theorem batch09_324_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 324 7 = true := by decide +kernel

private theorem batch09_324 : Covers01 9 matrixRows9 324 331 :=
  of_checked01 (d := 9) (start := 324) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_324_ok

private theorem batch09_331_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 331 7 = true := by decide +kernel

private theorem batch09_331 : Covers01 9 matrixRows9 331 338 :=
  of_checked01 (d := 9) (start := 331) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_331_ok

private theorem batch09_338_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 338 7 = true := by decide +kernel

private theorem batch09_338 : Covers01 9 matrixRows9 338 345 :=
  of_checked01 (d := 9) (start := 338) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_338_ok

private theorem batch09_345_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 345 7 = true := by decide +kernel

private theorem batch09_345 : Covers01 9 matrixRows9 345 352 :=
  of_checked01 (d := 9) (start := 345) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_345_ok

private theorem batch09_352_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 352 7 = true := by decide +kernel

private theorem batch09_352 : Covers01 9 matrixRows9 352 359 :=
  of_checked01 (d := 9) (start := 352) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_352_ok

private theorem batch09_359_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 359 7 = true := by decide +kernel

private theorem batch09_359 : Covers01 9 matrixRows9 359 366 :=
  of_checked01 (d := 9) (start := 359) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_359_ok

private theorem batch09_366_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 366 2 = true := by decide +kernel

private theorem batch09_366 : Covers01 9 matrixRows9 366 368 :=
  of_checked01 (d := 9) (start := 366) (n := 2) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_366_ok

theorem rows09_310 : Covers01 9 matrixRows9 310 368 :=
  (join01_rows (join01_rows (join01_rows batch09_310 batch09_317) (join01_rows batch09_324 batch09_331)) (join01_rows (join01_rows batch09_338 batch09_345) (join01_rows batch09_352 (join01_rows batch09_359 batch09_366))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_310
