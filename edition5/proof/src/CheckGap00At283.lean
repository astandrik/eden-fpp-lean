import LightBlock
import HourRows0
import RowJoin01
import TailTarget01
import CacheSecond00
import PriceData0

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch00_283_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 283 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_283 : Covers01 0 matrixRows0 283 290 :=
  of_checked01 (d := 0) (start := 283) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_283_ok

private theorem batch00_290_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 290 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_290 : Covers01 0 matrixRows0 290 297 :=
  of_checked01 (d := 0) (start := 290) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_290_ok

private theorem batch00_297_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 297 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_297 : Covers01 0 matrixRows0 297 304 :=
  of_checked01 (d := 0) (start := 297) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_297_ok

private theorem batch00_304_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 304 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_304 : Covers01 0 matrixRows0 304 311 :=
  of_checked01 (d := 0) (start := 304) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_304_ok

private theorem batch00_311_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 311 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_311 : Covers01 0 matrixRows0 311 318 :=
  of_checked01 (d := 0) (start := 311) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_311_ok

private theorem batch00_318_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 318 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_318 : Covers01 0 matrixRows0 318 325 :=
  of_checked01 (d := 0) (start := 318) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_318_ok

private theorem batch00_325_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 325 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_325 : Covers01 0 matrixRows0 325 332 :=
  of_checked01 (d := 0) (start := 325) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_325_ok

private theorem batch00_332_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 332 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_332 : Covers01 0 matrixRows0 332 339 :=
  of_checked01 (d := 0) (start := 332) (n := 7) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_332_ok

private theorem batch00_339_ok :
    blockCheck01 matrixRows0 (tailTarget 0 secondTable00) 339 2 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_339 : Covers01 0 matrixRows0 339 341 :=
  of_checked01 (d := 0) (start := 339) (n := 2) (tailTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_339_ok

theorem rows00_283 : Covers01 0 matrixRows0 283 341 :=
  (join01_rows (join01_rows (join01_rows batch00_283 batch00_290) (join01_rows batch00_297 batch00_304)) (join01_rows (join01_rows batch00_311 batch00_318) (join01_rows batch00_325 (join01_rows batch00_332 batch00_339))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_283
