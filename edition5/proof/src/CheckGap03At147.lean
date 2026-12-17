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


private theorem batch03_147_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 147 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_147 : Covers01 3 matrixRows3 147 151 :=
  of_checked01 (d := 3) (start := 147) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_147_ok

private theorem batch03_151_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 151 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_151 : Covers01 3 matrixRows3 151 155 :=
  of_checked01 (d := 3) (start := 151) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_151_ok

private theorem batch03_155_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 155 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_155 : Covers01 3 matrixRows3 155 159 :=
  of_checked01 (d := 3) (start := 155) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_155_ok

private theorem batch03_159_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 159 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_159 : Covers01 3 matrixRows3 159 163 :=
  of_checked01 (d := 3) (start := 159) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_159_ok

private theorem batch03_163_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 163 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_163 : Covers01 3 matrixRows3 163 167 :=
  of_checked01 (d := 3) (start := 163) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_163_ok

private theorem batch03_167_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 167 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_167 : Covers01 3 matrixRows3 167 171 :=
  of_checked01 (d := 3) (start := 167) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_167_ok

private theorem batch03_171_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 171 4 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_171 : Covers01 3 matrixRows3 171 175 :=
  of_checked01 (d := 3) (start := 171) (n := 4) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_171_ok

private theorem batch03_175_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 175 1 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_175 : Covers01 3 matrixRows3 175 176 :=
  of_checked01 (d := 3) (start := 175) (n := 1) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_175_ok

theorem rows03_147 : Covers01 3 matrixRows3 147 176 :=
  (join01_rows (join01_rows (join01_rows batch03_147 batch03_151) (join01_rows batch03_155 batch03_159)) (join01_rows (join01_rows batch03_163 batch03_167) (join01_rows batch03_171 batch03_175)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_147
