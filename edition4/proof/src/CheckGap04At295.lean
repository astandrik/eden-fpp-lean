import RowJoin01
import TailTarget01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_295_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 295 7 = true := by decide +kernel

private theorem batch04_295 : Covers01 4 matrixRows4 295 302 :=
  of_checked01 (d := 4) (start := 295) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_295_ok

private theorem batch04_302_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 302 7 = true := by decide +kernel

private theorem batch04_302 : Covers01 4 matrixRows4 302 309 :=
  of_checked01 (d := 4) (start := 302) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_302_ok

private theorem batch04_309_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 309 7 = true := by decide +kernel

private theorem batch04_309 : Covers01 4 matrixRows4 309 316 :=
  of_checked01 (d := 4) (start := 309) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_309_ok

private theorem batch04_316_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 316 7 = true := by decide +kernel

private theorem batch04_316 : Covers01 4 matrixRows4 316 323 :=
  of_checked01 (d := 4) (start := 316) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_316_ok

private theorem batch04_323_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 323 7 = true := by decide +kernel

private theorem batch04_323 : Covers01 4 matrixRows4 323 330 :=
  of_checked01 (d := 4) (start := 323) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_323_ok

private theorem batch04_330_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 330 7 = true := by decide +kernel

private theorem batch04_330 : Covers01 4 matrixRows4 330 337 :=
  of_checked01 (d := 4) (start := 330) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_330_ok

private theorem batch04_337_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 337 7 = true := by decide +kernel

private theorem batch04_337 : Covers01 4 matrixRows4 337 344 :=
  of_checked01 (d := 4) (start := 337) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_337_ok

private theorem batch04_344_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 344 7 = true := by decide +kernel

private theorem batch04_344 : Covers01 4 matrixRows4 344 351 :=
  of_checked01 (d := 4) (start := 344) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_344_ok

private theorem batch04_351_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 351 2 = true := by decide +kernel

private theorem batch04_351 : Covers01 4 matrixRows4 351 353 :=
  of_checked01 (d := 4) (start := 351) (n := 2) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_351_ok

theorem rows04_295 : Covers01 4 matrixRows4 295 353 :=
  (join01_rows (join01_rows (join01_rows batch04_295 batch04_302) (join01_rows batch04_309 batch04_316)) (join01_rows (join01_rows batch04_323 batch04_330) (join01_rows batch04_337 (join01_rows batch04_344 batch04_351))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_295
