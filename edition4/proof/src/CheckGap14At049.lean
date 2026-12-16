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


private theorem batch14_049_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 49 7 = true := by decide +kernel

private theorem batch14_049 : Covers01 14 matrixRows14 49 56 :=
  of_checked01 (d := 14) (start := 49) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_049_ok

private theorem batch14_056_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 56 7 = true := by decide +kernel

private theorem batch14_056 : Covers01 14 matrixRows14 56 63 :=
  of_checked01 (d := 14) (start := 56) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_056_ok

private theorem batch14_063_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 63 7 = true := by decide +kernel

private theorem batch14_063 : Covers01 14 matrixRows14 63 70 :=
  of_checked01 (d := 14) (start := 63) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_063_ok

private theorem batch14_070_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 70 7 = true := by decide +kernel

private theorem batch14_070 : Covers01 14 matrixRows14 70 77 :=
  of_checked01 (d := 14) (start := 70) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_070_ok

private theorem batch14_077_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 77 7 = true := by decide +kernel

private theorem batch14_077 : Covers01 14 matrixRows14 77 84 :=
  of_checked01 (d := 14) (start := 77) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_077_ok

private theorem batch14_084_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 84 7 = true := by decide +kernel

private theorem batch14_084 : Covers01 14 matrixRows14 84 91 :=
  of_checked01 (d := 14) (start := 84) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_084_ok

private theorem batch14_091_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 91 7 = true := by decide +kernel

private theorem batch14_091 : Covers01 14 matrixRows14 91 98 :=
  of_checked01 (d := 14) (start := 91) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_091_ok

theorem rows14_049 : Covers01 14 matrixRows14 49 98 :=
  (join01_rows (join01_rows batch14_049 (join01_rows batch14_056 batch14_063)) (join01_rows (join01_rows batch14_070 batch14_077) (join01_rows batch14_084 batch14_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_049
