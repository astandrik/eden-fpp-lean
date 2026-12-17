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


private theorem batch03_176_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 176 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_176 : Covers01 3 matrixRows3 176 180 :=
  of_checked01 (d := 3) (start := 176) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_176_ok

private theorem batch03_180_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 180 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_180 : Covers01 3 matrixRows3 180 184 :=
  of_checked01 (d := 3) (start := 180) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_180_ok

private theorem batch03_184_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 184 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_184 : Covers01 3 matrixRows3 184 188 :=
  of_checked01 (d := 3) (start := 184) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_184_ok

private theorem batch03_188_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 188 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_188 : Covers01 3 matrixRows3 188 192 :=
  of_checked01 (d := 3) (start := 188) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_188_ok

private theorem batch03_192_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 192 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_192 : Covers01 3 matrixRows3 192 196 :=
  of_checked01 (d := 3) (start := 192) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_192_ok

private theorem batch03_196_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 196 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_196 : Covers01 3 matrixRows3 196 200 :=
  of_checked01 (d := 3) (start := 196) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_196_ok

private theorem batch03_200_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 200 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_200 : Covers01 3 matrixRows3 200 204 :=
  of_checked01 (d := 3) (start := 200) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_200_ok

private theorem batch03_204_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 204 1 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_204 : Covers01 3 matrixRows3 204 205 :=
  of_checked01 (d := 3) (start := 204) (n := 1) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_204_ok

theorem rows03_176 : Covers01 3 matrixRows3 176 205 :=
  (join01_rows (join01_rows (join01_rows batch03_176 batch03_180) (join01_rows batch03_184 batch03_188)) (join01_rows (join01_rows batch03_192 batch03_196) (join01_rows batch03_200 batch03_204)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_176
