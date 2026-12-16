import RowJoin01
import WindowLink01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_000_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 0 7 = true := by decide +kernel

private theorem batch04_000 : Covers01 4 matrixRows4 0 7 :=
  of_checked01 (d := 4) (start := 0) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_000_ok

private theorem batch04_007_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 7 7 = true := by decide +kernel

private theorem batch04_007 : Covers01 4 matrixRows4 7 14 :=
  of_checked01 (d := 4) (start := 7) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_007_ok

private theorem batch04_014_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 14 7 = true := by decide +kernel

private theorem batch04_014 : Covers01 4 matrixRows4 14 21 :=
  of_checked01 (d := 4) (start := 14) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_014_ok

private theorem batch04_021_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 21 7 = true := by decide +kernel

private theorem batch04_021 : Covers01 4 matrixRows4 21 28 :=
  of_checked01 (d := 4) (start := 21) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_021_ok

private theorem batch04_028_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 28 7 = true := by decide +kernel

private theorem batch04_028 : Covers01 4 matrixRows4 28 35 :=
  of_checked01 (d := 4) (start := 28) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_028_ok

private theorem batch04_035_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 35 7 = true := by decide +kernel

private theorem batch04_035 : Covers01 4 matrixRows4 35 42 :=
  of_checked01 (d := 4) (start := 35) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_035_ok

private theorem batch04_042_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 42 7 = true := by decide +kernel

private theorem batch04_042 : Covers01 4 matrixRows4 42 49 :=
  of_checked01 (d := 4) (start := 42) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_042_ok

theorem rows04_000 : Covers01 4 matrixRows4 0 49 :=
  (join01_rows (join01_rows batch04_000 (join01_rows batch04_007 batch04_014)) (join01_rows (join01_rows batch04_021 batch04_028) (join01_rows batch04_035 batch04_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_000
