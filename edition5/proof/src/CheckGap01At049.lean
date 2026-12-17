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


private theorem batch01_049_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 49 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_049 : Covers01 1 matrixRows1 49 56 :=
  of_checked01 (d := 1) (start := 49) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_049_ok

private theorem batch01_056_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 56 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_056 : Covers01 1 matrixRows1 56 63 :=
  of_checked01 (d := 1) (start := 56) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_056_ok

private theorem batch01_063_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 63 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_063 : Covers01 1 matrixRows1 63 70 :=
  of_checked01 (d := 1) (start := 63) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_063_ok

private theorem batch01_070_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 70 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_070 : Covers01 1 matrixRows1 70 77 :=
  of_checked01 (d := 1) (start := 70) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_070_ok

private theorem batch01_077_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 77 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_077 : Covers01 1 matrixRows1 77 84 :=
  of_checked01 (d := 1) (start := 77) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_077_ok

private theorem batch01_084_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 84 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_084 : Covers01 1 matrixRows1 84 91 :=
  of_checked01 (d := 1) (start := 84) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_084_ok

private theorem batch01_091_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 91 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_091 : Covers01 1 matrixRows1 91 98 :=
  of_checked01 (d := 1) (start := 91) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_091_ok

theorem rows01_049 : Covers01 1 matrixRows1 49 98 :=
  (join01_rows (join01_rows batch01_049 (join01_rows batch01_056 batch01_063)) (join01_rows (join01_rows batch01_070 batch01_077) (join01_rows batch01_084 batch01_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_049
