import RowJoin01
import WindowLink01
import CacheSecond14
import PriceData14

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch14_000_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 0 7 = true := by decide +kernel

private theorem batch14_000 : Covers01 14 matrixRows14 0 7 :=
  of_checked01 (d := 14) (start := 0) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_000_ok

private theorem batch14_007_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 7 7 = true := by decide +kernel

private theorem batch14_007 : Covers01 14 matrixRows14 7 14 :=
  of_checked01 (d := 14) (start := 7) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_007_ok

private theorem batch14_014_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 14 7 = true := by decide +kernel

private theorem batch14_014 : Covers01 14 matrixRows14 14 21 :=
  of_checked01 (d := 14) (start := 14) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_014_ok

private theorem batch14_021_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 21 7 = true := by decide +kernel

private theorem batch14_021 : Covers01 14 matrixRows14 21 28 :=
  of_checked01 (d := 14) (start := 21) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_021_ok

private theorem batch14_028_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 28 7 = true := by decide +kernel

private theorem batch14_028 : Covers01 14 matrixRows14 28 35 :=
  of_checked01 (d := 14) (start := 28) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_028_ok

private theorem batch14_035_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 35 7 = true := by decide +kernel

private theorem batch14_035 : Covers01 14 matrixRows14 35 42 :=
  of_checked01 (d := 14) (start := 35) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_035_ok

private theorem batch14_042_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 42 7 = true := by decide +kernel

private theorem batch14_042 : Covers01 14 matrixRows14 42 49 :=
  of_checked01 (d := 14) (start := 42) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_042_ok

theorem rows14_000 : Covers01 14 matrixRows14 0 49 :=
  (join01_rows (join01_rows batch14_000 (join01_rows batch14_007 batch14_014)) (join01_rows (join01_rows batch14_021 batch14_028) (join01_rows batch14_035 batch14_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_000
