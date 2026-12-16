import RowJoin01
import TailTarget01
import CacheSecond16
import PriceData16

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch16_273_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 273 7 = true := by decide +kernel

private theorem batch16_273 : Covers01 16 matrixRows16 273 280 :=
  of_checked01 (d := 16) (start := 273) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_273_ok

private theorem batch16_280_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 280 7 = true := by decide +kernel

private theorem batch16_280 : Covers01 16 matrixRows16 280 287 :=
  of_checked01 (d := 16) (start := 280) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_280_ok

private theorem batch16_287_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 287 7 = true := by decide +kernel

private theorem batch16_287 : Covers01 16 matrixRows16 287 294 :=
  of_checked01 (d := 16) (start := 287) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_287_ok

private theorem batch16_294_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 294 7 = true := by decide +kernel

private theorem batch16_294 : Covers01 16 matrixRows16 294 301 :=
  of_checked01 (d := 16) (start := 294) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_294_ok

private theorem batch16_301_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 301 7 = true := by decide +kernel

private theorem batch16_301 : Covers01 16 matrixRows16 301 308 :=
  of_checked01 (d := 16) (start := 301) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_301_ok

private theorem batch16_308_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 308 7 = true := by decide +kernel

private theorem batch16_308 : Covers01 16 matrixRows16 308 315 :=
  of_checked01 (d := 16) (start := 308) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_308_ok

private theorem batch16_315_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 315 7 = true := by decide +kernel

private theorem batch16_315 : Covers01 16 matrixRows16 315 322 :=
  of_checked01 (d := 16) (start := 315) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_315_ok

private theorem batch16_322_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 322 7 = true := by decide +kernel

private theorem batch16_322 : Covers01 16 matrixRows16 322 329 :=
  of_checked01 (d := 16) (start := 322) (n := 7) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_322_ok

private theorem batch16_329_ok :
    blockCheck01 matrixRows16 (tailTarget 16 secondTable16) 329 2 = true := by decide +kernel

private theorem batch16_329 : Covers01 16 matrixRows16 329 331 :=
  of_checked01 (d := 16) (start := 329) (n := 2) (tailTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_329_ok

theorem rows16_273 : Covers01 16 matrixRows16 273 331 :=
  (join01_rows (join01_rows (join01_rows batch16_273 batch16_280) (join01_rows batch16_287 batch16_294)) (join01_rows (join01_rows batch16_301 batch16_308) (join01_rows batch16_315 (join01_rows batch16_322 batch16_329))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_273
