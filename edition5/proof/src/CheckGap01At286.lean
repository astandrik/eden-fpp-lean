import LightBlock
import HourRows1
import RowJoin01
import TailTarget01
import CacheSecond01
import PriceData1

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch01_286_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 286 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_286 : Covers01 1 matrixRows1 286 293 :=
  of_checked01 (d := 1) (start := 286) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_286_ok

private theorem batch01_293_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 293 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_293 : Covers01 1 matrixRows1 293 300 :=
  of_checked01 (d := 1) (start := 293) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_293_ok

private theorem batch01_300_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 300 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_300 : Covers01 1 matrixRows1 300 307 :=
  of_checked01 (d := 1) (start := 300) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_300_ok

private theorem batch01_307_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 307 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_307 : Covers01 1 matrixRows1 307 314 :=
  of_checked01 (d := 1) (start := 307) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_307_ok

private theorem batch01_314_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 314 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_314 : Covers01 1 matrixRows1 314 321 :=
  of_checked01 (d := 1) (start := 314) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_314_ok

private theorem batch01_321_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 321 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_321 : Covers01 1 matrixRows1 321 328 :=
  of_checked01 (d := 1) (start := 321) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_321_ok

private theorem batch01_328_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 328 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_328 : Covers01 1 matrixRows1 328 335 :=
  of_checked01 (d := 1) (start := 328) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_328_ok

private theorem batch01_335_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 335 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_335 : Covers01 1 matrixRows1 335 342 :=
  of_checked01 (d := 1) (start := 335) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_335_ok

private theorem batch01_342_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 342 2 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_342 : Covers01 1 matrixRows1 342 344 :=
  of_checked01 (d := 1) (start := 342) (n := 2) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_342_ok

theorem rows01_286 : Covers01 1 matrixRows1 286 344 :=
  (join01_rows (join01_rows (join01_rows batch01_286 batch01_293) (join01_rows batch01_300 batch01_307)) (join01_rows (join01_rows batch01_314 batch01_321) (join01_rows batch01_328 (join01_rows batch01_335 batch01_342))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_286
