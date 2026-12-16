import RowJoin01
import WindowLink01
import CacheSecond06
import PriceData6

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch06_000_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 0 7 = true := by decide +kernel

private theorem batch06_000 : Covers01 6 matrixRows6 0 7 :=
  of_checked01 (d := 6) (start := 0) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_000_ok

private theorem batch06_007_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 7 7 = true := by decide +kernel

private theorem batch06_007 : Covers01 6 matrixRows6 7 14 :=
  of_checked01 (d := 6) (start := 7) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_007_ok

private theorem batch06_014_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 14 7 = true := by decide +kernel

private theorem batch06_014 : Covers01 6 matrixRows6 14 21 :=
  of_checked01 (d := 6) (start := 14) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_014_ok

private theorem batch06_021_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 21 7 = true := by decide +kernel

private theorem batch06_021 : Covers01 6 matrixRows6 21 28 :=
  of_checked01 (d := 6) (start := 21) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_021_ok

private theorem batch06_028_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 28 7 = true := by decide +kernel

private theorem batch06_028 : Covers01 6 matrixRows6 28 35 :=
  of_checked01 (d := 6) (start := 28) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_028_ok

private theorem batch06_035_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 35 7 = true := by decide +kernel

private theorem batch06_035 : Covers01 6 matrixRows6 35 42 :=
  of_checked01 (d := 6) (start := 35) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_035_ok

private theorem batch06_042_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 42 7 = true := by decide +kernel

private theorem batch06_042 : Covers01 6 matrixRows6 42 49 :=
  of_checked01 (d := 6) (start := 42) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_042_ok

theorem rows06_000 : Covers01 6 matrixRows6 0 49 :=
  (join01_rows (join01_rows batch06_000 (join01_rows batch06_007 batch06_014)) (join01_rows (join01_rows batch06_021 batch06_028) (join01_rows batch06_035 batch06_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_000
