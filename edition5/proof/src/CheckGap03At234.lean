import LightBlock
import HourRows3
import RowJoin01
import TailTarget01
import CacheSecond03
import PriceData3

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch03_234_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 234 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_234 : Covers01 3 matrixRows3 234 241 :=
  of_checked01 (d := 3) (start := 234) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_234_ok

private theorem batch03_241_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 241 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_241 : Covers01 3 matrixRows3 241 248 :=
  of_checked01 (d := 3) (start := 241) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_241_ok

private theorem batch03_248_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 248 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_248 : Covers01 3 matrixRows3 248 255 :=
  of_checked01 (d := 3) (start := 248) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_248_ok

private theorem batch03_255_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 255 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_255 : Covers01 3 matrixRows3 255 262 :=
  of_checked01 (d := 3) (start := 255) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_255_ok

private theorem batch03_262_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 262 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_262 : Covers01 3 matrixRows3 262 269 :=
  of_checked01 (d := 3) (start := 262) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_262_ok

private theorem batch03_269_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 269 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_269 : Covers01 3 matrixRows3 269 276 :=
  of_checked01 (d := 3) (start := 269) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_269_ok

private theorem batch03_276_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 276 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_276 : Covers01 3 matrixRows3 276 283 :=
  of_checked01 (d := 3) (start := 276) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_276_ok

private theorem batch03_283_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 283 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_283 : Covers01 3 matrixRows3 283 290 :=
  of_checked01 (d := 3) (start := 283) (n := 7) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_283_ok

private theorem batch03_290_ok :
    blockCheck01 matrixRows3 (tailTarget 3 secondTable03) 290 2 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_290 : Covers01 3 matrixRows3 290 292 :=
  of_checked01 (d := 3) (start := 290) (n := 2) (tailTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_290_ok

theorem rows03_234 : Covers01 3 matrixRows3 234 292 :=
  (join01_rows (join01_rows (join01_rows batch03_234 batch03_241) (join01_rows batch03_248 batch03_255)) (join01_rows (join01_rows batch03_262 batch03_269) (join01_rows batch03_276 (join01_rows batch03_283 batch03_290))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_234
