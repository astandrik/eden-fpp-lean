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


private theorem batch02_347_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 347 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_347 : Covers01 2 matrixRows2 347 354 :=
  of_checked01 (d := 2) (start := 347) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_347_ok

private theorem batch02_354_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 354 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_354 : Covers01 2 matrixRows2 354 361 :=
  of_checked01 (d := 2) (start := 354) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_354_ok

private theorem batch02_361_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 361 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_361 : Covers01 2 matrixRows2 361 368 :=
  of_checked01 (d := 2) (start := 361) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_361_ok

private theorem batch02_368_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 368 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_368 : Covers01 2 matrixRows2 368 375 :=
  of_checked01 (d := 2) (start := 368) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_368_ok

private theorem batch02_375_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 375 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_375 : Covers01 2 matrixRows2 375 382 :=
  of_checked01 (d := 2) (start := 375) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_375_ok

private theorem batch02_382_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 382 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_382 : Covers01 2 matrixRows2 382 389 :=
  of_checked01 (d := 2) (start := 382) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_382_ok

private theorem batch02_389_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 389 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_389 : Covers01 2 matrixRows2 389 396 :=
  of_checked01 (d := 2) (start := 389) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_389_ok

private theorem batch02_396_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 396 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_396 : Covers01 2 matrixRows2 396 403 :=
  of_checked01 (d := 2) (start := 396) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_396_ok

private theorem batch02_403_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 403 2 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_403 : Covers01 2 matrixRows2 403 405 :=
  of_checked01 (d := 2) (start := 403) (n := 2) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_403_ok

theorem rows02_347 : Covers01 2 matrixRows2 347 405 :=
  (join01_rows (join01_rows (join01_rows batch02_347 batch02_354) (join01_rows batch02_361 batch02_368)) (join01_rows (join01_rows batch02_375 batch02_382) (join01_rows batch02_389 (join01_rows batch02_396 batch02_403))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_347
