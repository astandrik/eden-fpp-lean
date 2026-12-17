import LightBlock
import HourRows3
import RowJoin01
import WindowLink01
import CacheSecond03
import PriceData3

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch03_205_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 205 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_205 : Covers01 3 matrixRows3 205 209 :=
  of_checked01 (d := 3) (start := 205) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_205_ok

private theorem batch03_209_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 209 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_209 : Covers01 3 matrixRows3 209 213 :=
  of_checked01 (d := 3) (start := 209) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_209_ok

private theorem batch03_213_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 213 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_213 : Covers01 3 matrixRows3 213 217 :=
  of_checked01 (d := 3) (start := 213) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_213_ok

private theorem batch03_217_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 217 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_217 : Covers01 3 matrixRows3 217 221 :=
  of_checked01 (d := 3) (start := 217) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_217_ok

private theorem batch03_221_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 221 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_221 : Covers01 3 matrixRows3 221 225 :=
  of_checked01 (d := 3) (start := 221) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_221_ok

private theorem batch03_225_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 225 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_225 : Covers01 3 matrixRows3 225 229 :=
  of_checked01 (d := 3) (start := 225) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_225_ok

private theorem batch03_229_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 229 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_229 : Covers01 3 matrixRows3 229 233 :=
  of_checked01 (d := 3) (start := 229) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_229_ok

private theorem batch03_233_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 233 1 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_233 : Covers01 3 matrixRows3 233 234 :=
  of_checked01 (d := 3) (start := 233) (n := 1) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_233_ok

theorem rows03_205 : Covers01 3 matrixRows3 205 234 :=
  (join01_rows (join01_rows (join01_rows batch03_205 batch03_209) (join01_rows batch03_213 batch03_217)) (join01_rows (join01_rows batch03_221 batch03_225) (join01_rows batch03_229 batch03_233)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_205
