import RowJoin01
import TailTarget01
import CacheSecond13
import PriceData13

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch13_264_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 264 7 = true := by decide +kernel

private theorem batch13_264 : Covers01 13 matrixRows13 264 271 :=
  of_checked01 (d := 13) (start := 264) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_264_ok

private theorem batch13_271_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 271 7 = true := by decide +kernel

private theorem batch13_271 : Covers01 13 matrixRows13 271 278 :=
  of_checked01 (d := 13) (start := 271) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_271_ok

private theorem batch13_278_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 278 7 = true := by decide +kernel

private theorem batch13_278 : Covers01 13 matrixRows13 278 285 :=
  of_checked01 (d := 13) (start := 278) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_278_ok

private theorem batch13_285_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 285 7 = true := by decide +kernel

private theorem batch13_285 : Covers01 13 matrixRows13 285 292 :=
  of_checked01 (d := 13) (start := 285) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_285_ok

private theorem batch13_292_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 292 7 = true := by decide +kernel

private theorem batch13_292 : Covers01 13 matrixRows13 292 299 :=
  of_checked01 (d := 13) (start := 292) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_292_ok

private theorem batch13_299_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 299 7 = true := by decide +kernel

private theorem batch13_299 : Covers01 13 matrixRows13 299 306 :=
  of_checked01 (d := 13) (start := 299) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_299_ok

private theorem batch13_306_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 306 7 = true := by decide +kernel

private theorem batch13_306 : Covers01 13 matrixRows13 306 313 :=
  of_checked01 (d := 13) (start := 306) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_306_ok

private theorem batch13_313_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 313 7 = true := by decide +kernel

private theorem batch13_313 : Covers01 13 matrixRows13 313 320 :=
  of_checked01 (d := 13) (start := 313) (n := 7) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_313_ok

private theorem batch13_320_ok :
    blockCheck01 matrixRows13 (tailTarget 13 secondTable13) 320 2 = true := by decide +kernel

private theorem batch13_320 : Covers01 13 matrixRows13 320 322 :=
  of_checked01 (d := 13) (start := 320) (n := 2) (tailTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_320_ok

theorem rows13_264 : Covers01 13 matrixRows13 264 322 :=
  (join01_rows (join01_rows (join01_rows batch13_264 batch13_271) (join01_rows batch13_278 batch13_285)) (join01_rows (join01_rows batch13_292 batch13_299) (join01_rows batch13_306 (join01_rows batch13_313 batch13_320))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_264
