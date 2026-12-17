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


private theorem batch03_000_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 0 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_000 : Covers01 3 matrixRows3 0 7 :=
  of_checked01 (d := 3) (start := 0) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_000_ok

private theorem batch03_007_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 7 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_007 : Covers01 3 matrixRows3 7 14 :=
  of_checked01 (d := 3) (start := 7) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_007_ok

private theorem batch03_014_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 14 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_014 : Covers01 3 matrixRows3 14 21 :=
  of_checked01 (d := 3) (start := 14) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_014_ok

private theorem batch03_021_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 21 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_021 : Covers01 3 matrixRows3 21 28 :=
  of_checked01 (d := 3) (start := 21) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_021_ok

private theorem batch03_028_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 28 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_028 : Covers01 3 matrixRows3 28 35 :=
  of_checked01 (d := 3) (start := 28) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_028_ok

private theorem batch03_035_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 35 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_035 : Covers01 3 matrixRows3 35 42 :=
  of_checked01 (d := 3) (start := 35) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_035_ok

private theorem batch03_042_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 42 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_042 : Covers01 3 matrixRows3 42 49 :=
  of_checked01 (d := 3) (start := 42) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_042_ok

theorem rows03_000 : Covers01 3 matrixRows3 0 49 :=
  (join01_rows (join01_rows batch03_000 (join01_rows batch03_007 batch03_014)) (join01_rows (join01_rows batch03_021 batch03_028) (join01_rows batch03_035 batch03_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_000
