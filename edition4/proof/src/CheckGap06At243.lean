import RowJoin01
import TailTarget01
import CacheSecond06
import PriceData6

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch06_243_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 243 7 = true := by decide +kernel

private theorem batch06_243 : Covers01 6 matrixRows6 243 250 :=
  of_checked01 (d := 6) (start := 243) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_243_ok

private theorem batch06_250_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 250 7 = true := by decide +kernel

private theorem batch06_250 : Covers01 6 matrixRows6 250 257 :=
  of_checked01 (d := 6) (start := 250) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_250_ok

private theorem batch06_257_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 257 7 = true := by decide +kernel

private theorem batch06_257 : Covers01 6 matrixRows6 257 264 :=
  of_checked01 (d := 6) (start := 257) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_257_ok

private theorem batch06_264_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 264 7 = true := by decide +kernel

private theorem batch06_264 : Covers01 6 matrixRows6 264 271 :=
  of_checked01 (d := 6) (start := 264) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_264_ok

private theorem batch06_271_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 271 7 = true := by decide +kernel

private theorem batch06_271 : Covers01 6 matrixRows6 271 278 :=
  of_checked01 (d := 6) (start := 271) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_271_ok

private theorem batch06_278_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 278 7 = true := by decide +kernel

private theorem batch06_278 : Covers01 6 matrixRows6 278 285 :=
  of_checked01 (d := 6) (start := 278) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_278_ok

private theorem batch06_285_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 285 7 = true := by decide +kernel

private theorem batch06_285 : Covers01 6 matrixRows6 285 292 :=
  of_checked01 (d := 6) (start := 285) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_285_ok

private theorem batch06_292_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 292 7 = true := by decide +kernel

private theorem batch06_292 : Covers01 6 matrixRows6 292 299 :=
  of_checked01 (d := 6) (start := 292) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_292_ok

private theorem batch06_299_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 299 2 = true := by decide +kernel

private theorem batch06_299 : Covers01 6 matrixRows6 299 301 :=
  of_checked01 (d := 6) (start := 299) (n := 2) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_299_ok

theorem rows06_243 : Covers01 6 matrixRows6 243 301 :=
  (join01_rows (join01_rows (join01_rows batch06_243 batch06_250) (join01_rows batch06_257 batch06_264)) (join01_rows (join01_rows batch06_271 batch06_278) (join01_rows batch06_285 (join01_rows batch06_292 batch06_299))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_243
