import LightBlock
import HourRows3
import RowJoin01
import TailTarget01
import CacheSecond03
import PriceData3

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch03_292_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 292 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_292 : Covers01 3 matrixRows3 292 299 :=
  of_checked01 (d := 3) (start := 292) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_292_ok

private theorem batch03_299_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 299 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_299 : Covers01 3 matrixRows3 299 306 :=
  of_checked01 (d := 3) (start := 299) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_299_ok

private theorem batch03_306_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 306 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_306 : Covers01 3 matrixRows3 306 313 :=
  of_checked01 (d := 3) (start := 306) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_306_ok

private theorem batch03_313_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 313 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_313 : Covers01 3 matrixRows3 313 320 :=
  of_checked01 (d := 3) (start := 313) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_313_ok

private theorem batch03_320_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 320 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_320 : Covers01 3 matrixRows3 320 327 :=
  of_checked01 (d := 3) (start := 320) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_320_ok

private theorem batch03_327_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 327 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_327 : Covers01 3 matrixRows3 327 334 :=
  of_checked01 (d := 3) (start := 327) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_327_ok

private theorem batch03_334_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 334 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_334 : Covers01 3 matrixRows3 334 341 :=
  of_checked01 (d := 3) (start := 334) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_334_ok

private theorem batch03_341_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 341 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_341 : Covers01 3 matrixRows3 341 348 :=
  of_checked01 (d := 3) (start := 341) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_341_ok

private theorem batch03_348_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 348 2 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_348 : Covers01 3 matrixRows3 348 350 :=
  of_checked01 (d := 3) (start := 348) (n := 2) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_348_ok

theorem rows03_292 : Covers01 3 matrixRows3 292 350 :=
  (join01_rows (join01_rows (join01_rows batch03_292 batch03_299) (join01_rows batch03_306 batch03_313)) (join01_rows (join01_rows batch03_320 batch03_327) (join01_rows batch03_334 (join01_rows batch03_341 batch03_348))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_292
