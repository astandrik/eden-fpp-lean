import LightBlock
import HourRows2
import RowJoin01
import WindowLink01
import CacheSecond02
import PriceData2

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch02_147_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 147 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_147 : Covers01 2 matrixRows2 147 151 :=
  of_checked01 (d := 2) (start := 147) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_147_ok

private theorem batch02_151_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 151 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_151 : Covers01 2 matrixRows2 151 155 :=
  of_checked01 (d := 2) (start := 151) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_151_ok

private theorem batch02_155_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 155 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_155 : Covers01 2 matrixRows2 155 159 :=
  of_checked01 (d := 2) (start := 155) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_155_ok

private theorem batch02_159_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 159 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_159 : Covers01 2 matrixRows2 159 163 :=
  of_checked01 (d := 2) (start := 159) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_159_ok

private theorem batch02_163_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 163 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_163 : Covers01 2 matrixRows2 163 167 :=
  of_checked01 (d := 2) (start := 163) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_163_ok

private theorem batch02_167_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 167 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_167 : Covers01 2 matrixRows2 167 171 :=
  of_checked01 (d := 2) (start := 167) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_167_ok

private theorem batch02_171_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 171 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_171 : Covers01 2 matrixRows2 171 175 :=
  of_checked01 (d := 2) (start := 171) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_171_ok

theorem rows02_147 : Covers01 2 matrixRows2 147 175 :=
  (join01_rows (join01_rows batch02_147 (join01_rows batch02_151 batch02_155)) (join01_rows (join01_rows batch02_159 batch02_163) (join01_rows batch02_167 batch02_171)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_147
