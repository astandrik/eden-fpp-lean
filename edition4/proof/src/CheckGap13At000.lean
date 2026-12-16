import RowJoin01
import WindowLink01
import CacheSecond13
import PriceData13

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch13_000_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 0 7 = true := by decide +kernel

private theorem batch13_000 : Covers01 13 matrixRows13 0 7 :=
  of_checked01 (d := 13) (start := 0) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_000_ok

private theorem batch13_007_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 7 7 = true := by decide +kernel

private theorem batch13_007 : Covers01 13 matrixRows13 7 14 :=
  of_checked01 (d := 13) (start := 7) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_007_ok

private theorem batch13_014_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 14 7 = true := by decide +kernel

private theorem batch13_014 : Covers01 13 matrixRows13 14 21 :=
  of_checked01 (d := 13) (start := 14) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_014_ok

private theorem batch13_021_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 21 7 = true := by decide +kernel

private theorem batch13_021 : Covers01 13 matrixRows13 21 28 :=
  of_checked01 (d := 13) (start := 21) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_021_ok

private theorem batch13_028_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 28 7 = true := by decide +kernel

private theorem batch13_028 : Covers01 13 matrixRows13 28 35 :=
  of_checked01 (d := 13) (start := 28) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_028_ok

private theorem batch13_035_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 35 7 = true := by decide +kernel

private theorem batch13_035 : Covers01 13 matrixRows13 35 42 :=
  of_checked01 (d := 13) (start := 35) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_035_ok

private theorem batch13_042_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 42 7 = true := by decide +kernel

private theorem batch13_042 : Covers01 13 matrixRows13 42 49 :=
  of_checked01 (d := 13) (start := 42) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_042_ok

theorem rows13_000 : Covers01 13 matrixRows13 0 49 :=
  (join01_rows (join01_rows batch13_000 (join01_rows batch13_007 batch13_014)) (join01_rows (join01_rows batch13_021 batch13_028) (join01_rows batch13_035 batch13_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_000
