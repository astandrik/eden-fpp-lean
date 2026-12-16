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


private theorem batch10_049_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 49 7 = true := by decide +kernel

private theorem batch10_049 : Covers01 10 matrixRows10 49 56 :=
  of_checked01 (d := 10) (start := 49) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_049_ok

private theorem batch10_056_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 56 7 = true := by decide +kernel

private theorem batch10_056 : Covers01 10 matrixRows10 56 63 :=
  of_checked01 (d := 10) (start := 56) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_056_ok

private theorem batch10_063_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 63 7 = true := by decide +kernel

private theorem batch10_063 : Covers01 10 matrixRows10 63 70 :=
  of_checked01 (d := 10) (start := 63) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_063_ok

private theorem batch10_070_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 70 7 = true := by decide +kernel

private theorem batch10_070 : Covers01 10 matrixRows10 70 77 :=
  of_checked01 (d := 10) (start := 70) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_070_ok

private theorem batch10_077_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 77 7 = true := by decide +kernel

private theorem batch10_077 : Covers01 10 matrixRows10 77 84 :=
  of_checked01 (d := 10) (start := 77) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_077_ok

private theorem batch10_084_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 84 7 = true := by decide +kernel

private theorem batch10_084 : Covers01 10 matrixRows10 84 91 :=
  of_checked01 (d := 10) (start := 84) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_084_ok

private theorem batch10_091_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 91 7 = true := by decide +kernel

private theorem batch10_091 : Covers01 10 matrixRows10 91 98 :=
  of_checked01 (d := 10) (start := 91) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_091_ok

theorem rows10_049 : Covers01 10 matrixRows10 49 98 :=
  (join01_rows (join01_rows batch10_049 (join01_rows batch10_056 batch10_063)) (join01_rows (join01_rows batch10_070 batch10_077) (join01_rows batch10_084 batch10_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_049
