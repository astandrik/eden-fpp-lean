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


private theorem batch02_000_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 0 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_000 : Covers01 2 matrixRows2 0 7 :=
  of_checked01 (d := 2) (start := 0) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_000_ok

private theorem batch02_007_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 7 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_007 : Covers01 2 matrixRows2 7 14 :=
  of_checked01 (d := 2) (start := 7) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_007_ok

private theorem batch02_014_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 14 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_014 : Covers01 2 matrixRows2 14 21 :=
  of_checked01 (d := 2) (start := 14) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_014_ok

private theorem batch02_021_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 21 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_021 : Covers01 2 matrixRows2 21 28 :=
  of_checked01 (d := 2) (start := 21) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_021_ok

private theorem batch02_028_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 28 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_028 : Covers01 2 matrixRows2 28 35 :=
  of_checked01 (d := 2) (start := 28) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_028_ok

private theorem batch02_035_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 35 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_035 : Covers01 2 matrixRows2 35 42 :=
  of_checked01 (d := 2) (start := 35) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_035_ok

private theorem batch02_042_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 42 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_042 : Covers01 2 matrixRows2 42 49 :=
  of_checked01 (d := 2) (start := 42) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_042_ok

theorem rows02_000 : Covers01 2 matrixRows2 0 49 :=
  (join01_rows (join01_rows batch02_000 (join01_rows batch02_007 batch02_014)) (join01_rows (join01_rows batch02_021 batch02_028) (join01_rows batch02_035 batch02_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_000
