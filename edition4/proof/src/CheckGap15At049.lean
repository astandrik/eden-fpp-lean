import RowJoin01
import WindowLink01
import CacheSecond15
import PriceData15

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch15_049_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 49 7 = true := by decide +kernel

private theorem batch15_049 : Covers01 15 matrixRows15 49 56 :=
  of_checked01 (d := 15) (start := 49) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_049_ok

private theorem batch15_056_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 56 7 = true := by decide +kernel

private theorem batch15_056 : Covers01 15 matrixRows15 56 63 :=
  of_checked01 (d := 15) (start := 56) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_056_ok

private theorem batch15_063_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 63 7 = true := by decide +kernel

private theorem batch15_063 : Covers01 15 matrixRows15 63 70 :=
  of_checked01 (d := 15) (start := 63) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_063_ok

private theorem batch15_070_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 70 7 = true := by decide +kernel

private theorem batch15_070 : Covers01 15 matrixRows15 70 77 :=
  of_checked01 (d := 15) (start := 70) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_070_ok

private theorem batch15_077_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 77 7 = true := by decide +kernel

private theorem batch15_077 : Covers01 15 matrixRows15 77 84 :=
  of_checked01 (d := 15) (start := 77) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_077_ok

private theorem batch15_084_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 84 7 = true := by decide +kernel

private theorem batch15_084 : Covers01 15 matrixRows15 84 91 :=
  of_checked01 (d := 15) (start := 84) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_084_ok

private theorem batch15_091_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 91 7 = true := by decide +kernel

private theorem batch15_091 : Covers01 15 matrixRows15 91 98 :=
  of_checked01 (d := 15) (start := 91) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_091_ok

theorem rows15_049 : Covers01 15 matrixRows15 49 98 :=
  (join01_rows (join01_rows batch15_049 (join01_rows batch15_056 batch15_063)) (join01_rows (join01_rows batch15_070 batch15_077) (join01_rows batch15_084 batch15_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_049
