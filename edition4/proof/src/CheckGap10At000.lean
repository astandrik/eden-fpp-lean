import RowJoin01
import WindowLink01
import CacheSecond10
import PriceData10

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch10_000_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 0 7 = true := by decide +kernel

private theorem batch10_000 : Covers01 10 matrixRows10 0 7 :=
  of_checked01 (d := 10) (start := 0) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_000_ok

private theorem batch10_007_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 7 7 = true := by decide +kernel

private theorem batch10_007 : Covers01 10 matrixRows10 7 14 :=
  of_checked01 (d := 10) (start := 7) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_007_ok

private theorem batch10_014_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 14 7 = true := by decide +kernel

private theorem batch10_014 : Covers01 10 matrixRows10 14 21 :=
  of_checked01 (d := 10) (start := 14) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_014_ok

private theorem batch10_021_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 21 7 = true := by decide +kernel

private theorem batch10_021 : Covers01 10 matrixRows10 21 28 :=
  of_checked01 (d := 10) (start := 21) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_021_ok

private theorem batch10_028_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 28 7 = true := by decide +kernel

private theorem batch10_028 : Covers01 10 matrixRows10 28 35 :=
  of_checked01 (d := 10) (start := 28) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_028_ok

private theorem batch10_035_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 35 7 = true := by decide +kernel

private theorem batch10_035 : Covers01 10 matrixRows10 35 42 :=
  of_checked01 (d := 10) (start := 35) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_035_ok

private theorem batch10_042_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 42 7 = true := by decide +kernel

private theorem batch10_042 : Covers01 10 matrixRows10 42 49 :=
  of_checked01 (d := 10) (start := 42) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_042_ok

theorem rows10_000 : Covers01 10 matrixRows10 0 49 :=
  (join01_rows (join01_rows batch10_000 (join01_rows batch10_007 batch10_014)) (join01_rows (join01_rows batch10_021 batch10_028) (join01_rows batch10_035 batch10_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_000
