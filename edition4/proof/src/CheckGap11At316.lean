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


private theorem batch11_316_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 316 7 = true := by decide +kernel

private theorem batch11_316 : Covers01 11 matrixRows11 316 323 :=
  of_checked01 (d := 11) (start := 316) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_316_ok

private theorem batch11_323_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 323 7 = true := by decide +kernel

private theorem batch11_323 : Covers01 11 matrixRows11 323 330 :=
  of_checked01 (d := 11) (start := 323) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_323_ok

private theorem batch11_330_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 330 7 = true := by decide +kernel

private theorem batch11_330 : Covers01 11 matrixRows11 330 337 :=
  of_checked01 (d := 11) (start := 330) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_330_ok

private theorem batch11_337_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 337 7 = true := by decide +kernel

private theorem batch11_337 : Covers01 11 matrixRows11 337 344 :=
  of_checked01 (d := 11) (start := 337) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_337_ok

private theorem batch11_344_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 344 7 = true := by decide +kernel

private theorem batch11_344 : Covers01 11 matrixRows11 344 351 :=
  of_checked01 (d := 11) (start := 344) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_344_ok

private theorem batch11_351_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 351 7 = true := by decide +kernel

private theorem batch11_351 : Covers01 11 matrixRows11 351 358 :=
  of_checked01 (d := 11) (start := 351) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_351_ok

private theorem batch11_358_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 358 7 = true := by decide +kernel

private theorem batch11_358 : Covers01 11 matrixRows11 358 365 :=
  of_checked01 (d := 11) (start := 358) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_358_ok

private theorem batch11_365_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 365 7 = true := by decide +kernel

private theorem batch11_365 : Covers01 11 matrixRows11 365 372 :=
  of_checked01 (d := 11) (start := 365) (n := 7) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_365_ok

private theorem batch11_372_ok :
    blockCheck01 matrixRows11 (tailTarget 11 secondTable11) 372 2 = true := by decide +kernel

private theorem batch11_372 : Covers01 11 matrixRows11 372 374 :=
  of_checked01 (d := 11) (start := 372) (n := 2) (tailTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_372_ok

theorem rows11_316 : Covers01 11 matrixRows11 316 374 :=
  (join01_rows (join01_rows (join01_rows batch11_316 batch11_323) (join01_rows batch11_330 batch11_337)) (join01_rows (join01_rows batch11_344 batch11_351) (join01_rows batch11_358 (join01_rows batch11_365 batch11_372))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_316
