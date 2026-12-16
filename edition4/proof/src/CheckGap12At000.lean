import RowJoin01
import WindowLink01
import CacheSecond12
import PriceData12

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch12_000_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 0 7 = true := by decide +kernel

private theorem batch12_000 : Covers01 12 matrixRows12 0 7 :=
  of_checked01 (d := 12) (start := 0) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_000_ok

private theorem batch12_007_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 7 7 = true := by decide +kernel

private theorem batch12_007 : Covers01 12 matrixRows12 7 14 :=
  of_checked01 (d := 12) (start := 7) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_007_ok

private theorem batch12_014_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 14 7 = true := by decide +kernel

private theorem batch12_014 : Covers01 12 matrixRows12 14 21 :=
  of_checked01 (d := 12) (start := 14) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_014_ok

private theorem batch12_021_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 21 7 = true := by decide +kernel

private theorem batch12_021 : Covers01 12 matrixRows12 21 28 :=
  of_checked01 (d := 12) (start := 21) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_021_ok

private theorem batch12_028_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 28 7 = true := by decide +kernel

private theorem batch12_028 : Covers01 12 matrixRows12 28 35 :=
  of_checked01 (d := 12) (start := 28) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_028_ok

private theorem batch12_035_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 35 7 = true := by decide +kernel

private theorem batch12_035 : Covers01 12 matrixRows12 35 42 :=
  of_checked01 (d := 12) (start := 35) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_035_ok

private theorem batch12_042_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 42 7 = true := by decide +kernel

private theorem batch12_042 : Covers01 12 matrixRows12 42 49 :=
  of_checked01 (d := 12) (start := 42) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_042_ok

theorem rows12_000 : Covers01 12 matrixRows12 0 49 :=
  (join01_rows (join01_rows batch12_000 (join01_rows batch12_007 batch12_014)) (join01_rows (join01_rows batch12_021 batch12_028) (join01_rows batch12_035 batch12_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_000
