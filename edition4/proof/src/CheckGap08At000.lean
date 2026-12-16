import RowJoin01
import WindowLink01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_000_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 0 7 = true := by decide +kernel

private theorem batch08_000 : Covers01 8 matrixRows8 0 7 :=
  of_checked01 (d := 8) (start := 0) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_000_ok

private theorem batch08_007_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 7 7 = true := by decide +kernel

private theorem batch08_007 : Covers01 8 matrixRows8 7 14 :=
  of_checked01 (d := 8) (start := 7) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_007_ok

private theorem batch08_014_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 14 7 = true := by decide +kernel

private theorem batch08_014 : Covers01 8 matrixRows8 14 21 :=
  of_checked01 (d := 8) (start := 14) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_014_ok

private theorem batch08_021_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 21 7 = true := by decide +kernel

private theorem batch08_021 : Covers01 8 matrixRows8 21 28 :=
  of_checked01 (d := 8) (start := 21) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_021_ok

private theorem batch08_028_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 28 7 = true := by decide +kernel

private theorem batch08_028 : Covers01 8 matrixRows8 28 35 :=
  of_checked01 (d := 8) (start := 28) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_028_ok

private theorem batch08_035_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 35 7 = true := by decide +kernel

private theorem batch08_035 : Covers01 8 matrixRows8 35 42 :=
  of_checked01 (d := 8) (start := 35) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_035_ok

private theorem batch08_042_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 42 7 = true := by decide +kernel

private theorem batch08_042 : Covers01 8 matrixRows8 42 49 :=
  of_checked01 (d := 8) (start := 42) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_042_ok

theorem rows08_000 : Covers01 8 matrixRows8 0 49 :=
  (join01_rows (join01_rows batch08_000 (join01_rows batch08_007 batch08_014)) (join01_rows (join01_rows batch08_021 batch08_028) (join01_rows batch08_035 batch08_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_000
