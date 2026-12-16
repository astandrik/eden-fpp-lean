import RowJoin01
import WindowLink01
import CacheSecond09
import PriceData9

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch09_000_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 0 7 = true := by decide +kernel

private theorem batch09_000 : Covers01 9 matrixRows9 0 7 :=
  of_checked01 (d := 9) (start := 0) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_000_ok

private theorem batch09_007_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 7 7 = true := by decide +kernel

private theorem batch09_007 : Covers01 9 matrixRows9 7 14 :=
  of_checked01 (d := 9) (start := 7) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_007_ok

private theorem batch09_014_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 14 7 = true := by decide +kernel

private theorem batch09_014 : Covers01 9 matrixRows9 14 21 :=
  of_checked01 (d := 9) (start := 14) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_014_ok

private theorem batch09_021_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 21 7 = true := by decide +kernel

private theorem batch09_021 : Covers01 9 matrixRows9 21 28 :=
  of_checked01 (d := 9) (start := 21) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_021_ok

private theorem batch09_028_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 28 7 = true := by decide +kernel

private theorem batch09_028 : Covers01 9 matrixRows9 28 35 :=
  of_checked01 (d := 9) (start := 28) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_028_ok

private theorem batch09_035_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 35 7 = true := by decide +kernel

private theorem batch09_035 : Covers01 9 matrixRows9 35 42 :=
  of_checked01 (d := 9) (start := 35) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_035_ok

private theorem batch09_042_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 42 7 = true := by decide +kernel

private theorem batch09_042 : Covers01 9 matrixRows9 42 49 :=
  of_checked01 (d := 9) (start := 42) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_042_ok

theorem rows09_000 : Covers01 9 matrixRows9 0 49 :=
  (join01_rows (join01_rows batch09_000 (join01_rows batch09_007 batch09_014)) (join01_rows (join01_rows batch09_021 batch09_028) (join01_rows batch09_035 batch09_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_000
