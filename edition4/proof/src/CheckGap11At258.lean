import RowJoin01
import TailTarget01
import CacheSecond11
import PriceData11

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch11_258_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 258 7 = true := by decide +kernel

private theorem batch11_258 : Covers01 11 matrixRows11 258 265 :=
  of_checked01 (d := 11) (start := 258) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_258_ok

private theorem batch11_265_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 265 7 = true := by decide +kernel

private theorem batch11_265 : Covers01 11 matrixRows11 265 272 :=
  of_checked01 (d := 11) (start := 265) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_265_ok

private theorem batch11_272_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 272 7 = true := by decide +kernel

private theorem batch11_272 : Covers01 11 matrixRows11 272 279 :=
  of_checked01 (d := 11) (start := 272) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_272_ok

private theorem batch11_279_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 279 7 = true := by decide +kernel

private theorem batch11_279 : Covers01 11 matrixRows11 279 286 :=
  of_checked01 (d := 11) (start := 279) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_279_ok

private theorem batch11_286_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 286 7 = true := by decide +kernel

private theorem batch11_286 : Covers01 11 matrixRows11 286 293 :=
  of_checked01 (d := 11) (start := 286) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_286_ok

private theorem batch11_293_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 293 7 = true := by decide +kernel

private theorem batch11_293 : Covers01 11 matrixRows11 293 300 :=
  of_checked01 (d := 11) (start := 293) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_293_ok

private theorem batch11_300_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 300 7 = true := by decide +kernel

private theorem batch11_300 : Covers01 11 matrixRows11 300 307 :=
  of_checked01 (d := 11) (start := 300) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_300_ok

private theorem batch11_307_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 307 7 = true := by decide +kernel

private theorem batch11_307 : Covers01 11 matrixRows11 307 314 :=
  of_checked01 (d := 11) (start := 307) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_307_ok

private theorem batch11_314_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 314 2 = true := by decide +kernel

private theorem batch11_314 : Covers01 11 matrixRows11 314 316 :=
  of_checked01 (d := 11) (start := 314) (n := 2) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_314_ok

theorem rows11_258 : Covers01 11 matrixRows11 258 316 :=
  (join01_rows (join01_rows (join01_rows batch11_258 batch11_265) (join01_rows batch11_272 batch11_279)) (join01_rows (join01_rows batch11_286 batch11_293) (join01_rows batch11_300 (join01_rows batch11_307 batch11_314))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_258
