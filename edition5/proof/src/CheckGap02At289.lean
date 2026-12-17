import LightBlock
import HourRows2
import RowJoin01
import TailTarget01
import CacheSecond02
import PriceData2

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch02_289_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 289 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_289 : Covers01 2 matrixRows2 289 296 :=
  of_checked01 (d := 2) (start := 289) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_289_ok

private theorem batch02_296_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 296 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_296 : Covers01 2 matrixRows2 296 303 :=
  of_checked01 (d := 2) (start := 296) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_296_ok

private theorem batch02_303_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 303 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_303 : Covers01 2 matrixRows2 303 310 :=
  of_checked01 (d := 2) (start := 303) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_303_ok

private theorem batch02_310_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 310 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_310 : Covers01 2 matrixRows2 310 317 :=
  of_checked01 (d := 2) (start := 310) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_310_ok

private theorem batch02_317_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 317 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_317 : Covers01 2 matrixRows2 317 324 :=
  of_checked01 (d := 2) (start := 317) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_317_ok

private theorem batch02_324_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 324 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_324 : Covers01 2 matrixRows2 324 331 :=
  of_checked01 (d := 2) (start := 324) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_324_ok

private theorem batch02_331_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 331 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_331 : Covers01 2 matrixRows2 331 338 :=
  of_checked01 (d := 2) (start := 331) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_331_ok

private theorem batch02_338_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 338 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_338 : Covers01 2 matrixRows2 338 345 :=
  of_checked01 (d := 2) (start := 338) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_338_ok

private theorem batch02_345_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 345 2 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_345 : Covers01 2 matrixRows2 345 347 :=
  of_checked01 (d := 2) (start := 345) (n := 2) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_345_ok

theorem rows02_289 : Covers01 2 matrixRows2 289 347 :=
  (join01_rows (join01_rows (join01_rows batch02_289 batch02_296) (join01_rows batch02_303 batch02_310)) (join01_rows (join01_rows batch02_317 batch02_324) (join01_rows batch02_331 (join01_rows batch02_338 batch02_345))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_289
