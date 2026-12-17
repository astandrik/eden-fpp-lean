import LightBlock
import HourRows1
import RowJoin01
import WindowLink01
import CacheSecond01
import PriceData1

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch01_147_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 147 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_147 : Covers01 1 matrixRows1 147 151 :=
  of_checked01 (d := 1) (start := 147) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_147_ok

private theorem batch01_151_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 151 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_151 : Covers01 1 matrixRows1 151 155 :=
  of_checked01 (d := 1) (start := 151) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_151_ok

private theorem batch01_155_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 155 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_155 : Covers01 1 matrixRows1 155 159 :=
  of_checked01 (d := 1) (start := 155) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_155_ok

private theorem batch01_159_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 159 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_159 : Covers01 1 matrixRows1 159 163 :=
  of_checked01 (d := 1) (start := 159) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_159_ok

private theorem batch01_163_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 163 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_163 : Covers01 1 matrixRows1 163 167 :=
  of_checked01 (d := 1) (start := 163) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_163_ok

private theorem batch01_167_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 167 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_167 : Covers01 1 matrixRows1 167 171 :=
  of_checked01 (d := 1) (start := 167) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_167_ok

private theorem batch01_171_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 171 3 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_171 : Covers01 1 matrixRows1 171 174 :=
  of_checked01 (d := 1) (start := 171) (n := 3) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_171_ok

theorem rows01_147 : Covers01 1 matrixRows1 147 174 :=
  (join01_rows (join01_rows batch01_147 (join01_rows batch01_151 batch01_155)) (join01_rows (join01_rows batch01_159 batch01_163) (join01_rows batch01_167 batch01_171)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_147
