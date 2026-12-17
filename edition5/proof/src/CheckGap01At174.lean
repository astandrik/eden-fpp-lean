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


private theorem batch01_174_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 174 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_174 : Covers01 1 matrixRows1 174 178 :=
  of_checked01 (d := 1) (start := 174) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_174_ok

private theorem batch01_178_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 178 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_178 : Covers01 1 matrixRows1 178 182 :=
  of_checked01 (d := 1) (start := 178) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_178_ok

private theorem batch01_182_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 182 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_182 : Covers01 1 matrixRows1 182 186 :=
  of_checked01 (d := 1) (start := 182) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_182_ok

private theorem batch01_186_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 186 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_186 : Covers01 1 matrixRows1 186 190 :=
  of_checked01 (d := 1) (start := 186) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_186_ok

private theorem batch01_190_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 190 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_190 : Covers01 1 matrixRows1 190 194 :=
  of_checked01 (d := 1) (start := 190) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_190_ok

private theorem batch01_194_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 194 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_194 : Covers01 1 matrixRows1 194 198 :=
  of_checked01 (d := 1) (start := 194) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_194_ok

private theorem batch01_198_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 198 3 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_198 : Covers01 1 matrixRows1 198 201 :=
  of_checked01 (d := 1) (start := 198) (n := 3) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_198_ok

theorem rows01_174 : Covers01 1 matrixRows1 174 201 :=
  (join01_rows (join01_rows batch01_174 (join01_rows batch01_178 batch01_182)) (join01_rows (join01_rows batch01_186 batch01_190) (join01_rows batch01_194 batch01_198)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_174
