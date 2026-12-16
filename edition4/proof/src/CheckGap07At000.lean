import RowJoin01
import WindowLink01
import CacheSecond07
import PriceData7

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch07_000_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 0 7 = true := by decide +kernel

private theorem batch07_000 : Covers01 7 matrixRows7 0 7 :=
  of_checked01 (d := 7) (start := 0) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_000_ok

private theorem batch07_007_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 7 7 = true := by decide +kernel

private theorem batch07_007 : Covers01 7 matrixRows7 7 14 :=
  of_checked01 (d := 7) (start := 7) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_007_ok

private theorem batch07_014_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 14 7 = true := by decide +kernel

private theorem batch07_014 : Covers01 7 matrixRows7 14 21 :=
  of_checked01 (d := 7) (start := 14) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_014_ok

private theorem batch07_021_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 21 7 = true := by decide +kernel

private theorem batch07_021 : Covers01 7 matrixRows7 21 28 :=
  of_checked01 (d := 7) (start := 21) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_021_ok

private theorem batch07_028_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 28 7 = true := by decide +kernel

private theorem batch07_028 : Covers01 7 matrixRows7 28 35 :=
  of_checked01 (d := 7) (start := 28) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_028_ok

private theorem batch07_035_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 35 7 = true := by decide +kernel

private theorem batch07_035 : Covers01 7 matrixRows7 35 42 :=
  of_checked01 (d := 7) (start := 35) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_035_ok

private theorem batch07_042_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 42 7 = true := by decide +kernel

private theorem batch07_042 : Covers01 7 matrixRows7 42 49 :=
  of_checked01 (d := 7) (start := 42) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_042_ok

theorem rows07_000 : Covers01 7 matrixRows7 0 49 :=
  (join01_rows (join01_rows batch07_000 (join01_rows batch07_007 batch07_014)) (join01_rows (join01_rows batch07_021 batch07_028) (join01_rows batch07_035 batch07_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_000
