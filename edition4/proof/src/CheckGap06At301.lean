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


private theorem batch06_301_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 301 7 = true := by decide +kernel

private theorem batch06_301 : Covers01 6 matrixRows6 301 308 :=
  of_checked01 (d := 6) (start := 301) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_301_ok

private theorem batch06_308_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 308 7 = true := by decide +kernel

private theorem batch06_308 : Covers01 6 matrixRows6 308 315 :=
  of_checked01 (d := 6) (start := 308) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_308_ok

private theorem batch06_315_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 315 7 = true := by decide +kernel

private theorem batch06_315 : Covers01 6 matrixRows6 315 322 :=
  of_checked01 (d := 6) (start := 315) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_315_ok

private theorem batch06_322_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 322 7 = true := by decide +kernel

private theorem batch06_322 : Covers01 6 matrixRows6 322 329 :=
  of_checked01 (d := 6) (start := 322) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_322_ok

private theorem batch06_329_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 329 7 = true := by decide +kernel

private theorem batch06_329 : Covers01 6 matrixRows6 329 336 :=
  of_checked01 (d := 6) (start := 329) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_329_ok

private theorem batch06_336_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 336 7 = true := by decide +kernel

private theorem batch06_336 : Covers01 6 matrixRows6 336 343 :=
  of_checked01 (d := 6) (start := 336) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_336_ok

private theorem batch06_343_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 343 7 = true := by decide +kernel

private theorem batch06_343 : Covers01 6 matrixRows6 343 350 :=
  of_checked01 (d := 6) (start := 343) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_343_ok

private theorem batch06_350_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 350 7 = true := by decide +kernel

private theorem batch06_350 : Covers01 6 matrixRows6 350 357 :=
  of_checked01 (d := 6) (start := 350) (n := 7) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_350_ok

private theorem batch06_357_ok :
    blockCheck01 matrixRows6 (tailTarget 6 secondTable06) 357 2 = true := by decide +kernel

private theorem batch06_357 : Covers01 6 matrixRows6 357 359 :=
  of_checked01 (d := 6) (start := 357) (n := 2) (tailTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_357_ok

theorem rows06_301 : Covers01 6 matrixRows6 301 359 :=
  (join01_rows (join01_rows (join01_rows batch06_301 batch06_308) (join01_rows batch06_315 batch06_322)) (join01_rows (join01_rows batch06_329 batch06_336) (join01_rows batch06_343 (join01_rows batch06_350 batch06_357))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_301
