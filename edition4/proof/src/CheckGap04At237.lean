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


private theorem batch04_237_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 237 7 = true := by decide +kernel

private theorem batch04_237 : Covers01 4 matrixRows4 237 244 :=
  of_checked01 (d := 4) (start := 237) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_237_ok

private theorem batch04_244_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 244 7 = true := by decide +kernel

private theorem batch04_244 : Covers01 4 matrixRows4 244 251 :=
  of_checked01 (d := 4) (start := 244) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_244_ok

private theorem batch04_251_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 251 7 = true := by decide +kernel

private theorem batch04_251 : Covers01 4 matrixRows4 251 258 :=
  of_checked01 (d := 4) (start := 251) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_251_ok

private theorem batch04_258_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 258 7 = true := by decide +kernel

private theorem batch04_258 : Covers01 4 matrixRows4 258 265 :=
  of_checked01 (d := 4) (start := 258) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_258_ok

private theorem batch04_265_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 265 7 = true := by decide +kernel

private theorem batch04_265 : Covers01 4 matrixRows4 265 272 :=
  of_checked01 (d := 4) (start := 265) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_265_ok

private theorem batch04_272_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 272 7 = true := by decide +kernel

private theorem batch04_272 : Covers01 4 matrixRows4 272 279 :=
  of_checked01 (d := 4) (start := 272) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_272_ok

private theorem batch04_279_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 279 7 = true := by decide +kernel

private theorem batch04_279 : Covers01 4 matrixRows4 279 286 :=
  of_checked01 (d := 4) (start := 279) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_279_ok

private theorem batch04_286_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 286 7 = true := by decide +kernel

private theorem batch04_286 : Covers01 4 matrixRows4 286 293 :=
  of_checked01 (d := 4) (start := 286) (n := 7) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_286_ok

private theorem batch04_293_ok :
    blockCheck01 matrixRows4 (tailTarget 4 secondTable04) 293 2 = true := by decide +kernel

private theorem batch04_293 : Covers01 4 matrixRows4 293 295 :=
  of_checked01 (d := 4) (start := 293) (n := 2) (tailTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_293_ok

theorem rows04_237 : Covers01 4 matrixRows4 237 295 :=
  (join01_rows (join01_rows (join01_rows batch04_237 batch04_244) (join01_rows batch04_251 batch04_258)) (join01_rows (join01_rows batch04_265 batch04_272) (join01_rows batch04_279 (join01_rows batch04_286 batch04_293))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_237
