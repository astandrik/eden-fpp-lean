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


private theorem batch01_201_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 201 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_201 : Covers01 1 matrixRows1 201 205 :=
  of_checked01 (d := 1) (start := 201) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_201_ok

private theorem batch01_205_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 205 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_205 : Covers01 1 matrixRows1 205 209 :=
  of_checked01 (d := 1) (start := 205) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_205_ok

private theorem batch01_209_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 209 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_209 : Covers01 1 matrixRows1 209 213 :=
  of_checked01 (d := 1) (start := 209) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_209_ok

private theorem batch01_213_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 213 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_213 : Covers01 1 matrixRows1 213 217 :=
  of_checked01 (d := 1) (start := 213) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_213_ok

private theorem batch01_217_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 217 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_217 : Covers01 1 matrixRows1 217 221 :=
  of_checked01 (d := 1) (start := 217) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_217_ok

private theorem batch01_221_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 221 4 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_221 : Covers01 1 matrixRows1 221 225 :=
  of_checked01 (d := 1) (start := 221) (n := 4) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_221_ok

private theorem batch01_225_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 225 3 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_225 : Covers01 1 matrixRows1 225 228 :=
  of_checked01 (d := 1) (start := 225) (n := 3) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_225_ok

theorem rows01_201 : Covers01 1 matrixRows1 201 228 :=
  (join01_rows (join01_rows batch01_201 (join01_rows batch01_205 batch01_209)) (join01_rows (join01_rows batch01_213 batch01_217) (join01_rows batch01_221 batch01_225)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_201
