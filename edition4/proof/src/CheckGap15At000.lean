import RowJoin01
import WindowLink01
import CacheSecond15
import PriceData15

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch15_000_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 0 7 = true := by decide +kernel

private theorem batch15_000 : Covers01 15 matrixRows15 0 7 :=
  of_checked01 (d := 15) (start := 0) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_000_ok

private theorem batch15_007_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 7 7 = true := by decide +kernel

private theorem batch15_007 : Covers01 15 matrixRows15 7 14 :=
  of_checked01 (d := 15) (start := 7) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_007_ok

private theorem batch15_014_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 14 7 = true := by decide +kernel

private theorem batch15_014 : Covers01 15 matrixRows15 14 21 :=
  of_checked01 (d := 15) (start := 14) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_014_ok

private theorem batch15_021_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 21 7 = true := by decide +kernel

private theorem batch15_021 : Covers01 15 matrixRows15 21 28 :=
  of_checked01 (d := 15) (start := 21) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_021_ok

private theorem batch15_028_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 28 7 = true := by decide +kernel

private theorem batch15_028 : Covers01 15 matrixRows15 28 35 :=
  of_checked01 (d := 15) (start := 28) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_028_ok

private theorem batch15_035_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 35 7 = true := by decide +kernel

private theorem batch15_035 : Covers01 15 matrixRows15 35 42 :=
  of_checked01 (d := 15) (start := 35) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_035_ok

private theorem batch15_042_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 42 7 = true := by decide +kernel

private theorem batch15_042 : Covers01 15 matrixRows15 42 49 :=
  of_checked01 (d := 15) (start := 42) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_042_ok

theorem rows15_000 : Covers01 15 matrixRows15 0 49 :=
  (join01_rows (join01_rows batch15_000 (join01_rows batch15_007 batch15_014)) (join01_rows (join01_rows batch15_021 batch15_028) (join01_rows batch15_035 batch15_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_000
