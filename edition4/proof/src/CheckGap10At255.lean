import RowJoin01
import TailTarget01
import CacheSecond10
import PriceData10

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch10_255_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 255 7 = true := by decide +kernel

private theorem batch10_255 : Covers01 10 matrixRows10 255 262 :=
  of_checked01 (d := 10) (start := 255) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_255_ok

private theorem batch10_262_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 262 7 = true := by decide +kernel

private theorem batch10_262 : Covers01 10 matrixRows10 262 269 :=
  of_checked01 (d := 10) (start := 262) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_262_ok

private theorem batch10_269_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 269 7 = true := by decide +kernel

private theorem batch10_269 : Covers01 10 matrixRows10 269 276 :=
  of_checked01 (d := 10) (start := 269) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_269_ok

private theorem batch10_276_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 276 7 = true := by decide +kernel

private theorem batch10_276 : Covers01 10 matrixRows10 276 283 :=
  of_checked01 (d := 10) (start := 276) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_276_ok

private theorem batch10_283_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 283 7 = true := by decide +kernel

private theorem batch10_283 : Covers01 10 matrixRows10 283 290 :=
  of_checked01 (d := 10) (start := 283) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_283_ok

private theorem batch10_290_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 290 7 = true := by decide +kernel

private theorem batch10_290 : Covers01 10 matrixRows10 290 297 :=
  of_checked01 (d := 10) (start := 290) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_290_ok

private theorem batch10_297_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 297 7 = true := by decide +kernel

private theorem batch10_297 : Covers01 10 matrixRows10 297 304 :=
  of_checked01 (d := 10) (start := 297) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_297_ok

private theorem batch10_304_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 304 7 = true := by decide +kernel

private theorem batch10_304 : Covers01 10 matrixRows10 304 311 :=
  of_checked01 (d := 10) (start := 304) (n := 7) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_304_ok

private theorem batch10_311_ok :
    blockCheck01 matrixRows10 (tailTarget 10 secondTable10) 311 2 = true := by decide +kernel

private theorem batch10_311 : Covers01 10 matrixRows10 311 313 :=
  of_checked01 (d := 10) (start := 311) (n := 2) (tailTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_311_ok

theorem rows10_255 : Covers01 10 matrixRows10 255 313 :=
  (join01_rows (join01_rows (join01_rows batch10_255 batch10_262) (join01_rows batch10_269 batch10_276)) (join01_rows (join01_rows batch10_283 batch10_290) (join01_rows batch10_297 (join01_rows batch10_304 batch10_311))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_255
