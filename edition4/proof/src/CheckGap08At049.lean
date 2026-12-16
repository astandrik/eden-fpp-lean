import RowJoin01
import WindowLink01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_049_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 49 7 = true := by decide +kernel

private theorem batch08_049 : Covers01 8 matrixRows8 49 56 :=
  of_checked01 (d := 8) (start := 49) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_049_ok

private theorem batch08_056_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 56 7 = true := by decide +kernel

private theorem batch08_056 : Covers01 8 matrixRows8 56 63 :=
  of_checked01 (d := 8) (start := 56) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_056_ok

private theorem batch08_063_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 63 7 = true := by decide +kernel

private theorem batch08_063 : Covers01 8 matrixRows8 63 70 :=
  of_checked01 (d := 8) (start := 63) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_063_ok

private theorem batch08_070_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 70 7 = true := by decide +kernel

private theorem batch08_070 : Covers01 8 matrixRows8 70 77 :=
  of_checked01 (d := 8) (start := 70) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_070_ok

private theorem batch08_077_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 77 7 = true := by decide +kernel

private theorem batch08_077 : Covers01 8 matrixRows8 77 84 :=
  of_checked01 (d := 8) (start := 77) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_077_ok

private theorem batch08_084_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 84 7 = true := by decide +kernel

private theorem batch08_084 : Covers01 8 matrixRows8 84 91 :=
  of_checked01 (d := 8) (start := 84) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_084_ok

private theorem batch08_091_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 91 7 = true := by decide +kernel

private theorem batch08_091 : Covers01 8 matrixRows8 91 98 :=
  of_checked01 (d := 8) (start := 91) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_091_ok

theorem rows08_049 : Covers01 8 matrixRows8 49 98 :=
  (join01_rows (join01_rows batch08_049 (join01_rows batch08_056 batch08_063)) (join01_rows (join01_rows batch08_070 batch08_077) (join01_rows batch08_084 batch08_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_049
