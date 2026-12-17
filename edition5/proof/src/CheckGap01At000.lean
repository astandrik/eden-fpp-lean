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


private theorem batch01_000_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 0 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_000 : Covers01 1 matrixRows1 0 7 :=
  of_checked01 (d := 1) (start := 0) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_000_ok

private theorem batch01_007_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 7 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_007 : Covers01 1 matrixRows1 7 14 :=
  of_checked01 (d := 1) (start := 7) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_007_ok

private theorem batch01_014_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 14 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_014 : Covers01 1 matrixRows1 14 21 :=
  of_checked01 (d := 1) (start := 14) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_014_ok

private theorem batch01_021_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 21 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_021 : Covers01 1 matrixRows1 21 28 :=
  of_checked01 (d := 1) (start := 21) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_021_ok

private theorem batch01_028_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 28 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_028 : Covers01 1 matrixRows1 28 35 :=
  of_checked01 (d := 1) (start := 28) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_028_ok

private theorem batch01_035_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 35 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_035 : Covers01 1 matrixRows1 35 42 :=
  of_checked01 (d := 1) (start := 35) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_035_ok

private theorem batch01_042_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 42 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_042 : Covers01 1 matrixRows1 42 49 :=
  of_checked01 (d := 1) (start := 42) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_042_ok

theorem rows01_000 : Covers01 1 matrixRows1 0 49 :=
  (join01_rows (join01_rows batch01_000 (join01_rows batch01_007 batch01_014)) (join01_rows (join01_rows batch01_021 batch01_028) (join01_rows batch01_035 batch01_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_000
