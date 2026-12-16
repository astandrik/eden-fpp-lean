import RowJoin01
import WindowLink01
import CacheSecond06
import PriceData6

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch06_049_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 49 7 = true := by decide +kernel

private theorem batch06_049 : Covers01 6 matrixRows6 49 56 :=
  of_checked01 (d := 6) (start := 49) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_049_ok

private theorem batch06_056_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 56 7 = true := by decide +kernel

private theorem batch06_056 : Covers01 6 matrixRows6 56 63 :=
  of_checked01 (d := 6) (start := 56) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_056_ok

private theorem batch06_063_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 63 7 = true := by decide +kernel

private theorem batch06_063 : Covers01 6 matrixRows6 63 70 :=
  of_checked01 (d := 6) (start := 63) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_063_ok

private theorem batch06_070_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 70 7 = true := by decide +kernel

private theorem batch06_070 : Covers01 6 matrixRows6 70 77 :=
  of_checked01 (d := 6) (start := 70) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_070_ok

private theorem batch06_077_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 77 7 = true := by decide +kernel

private theorem batch06_077 : Covers01 6 matrixRows6 77 84 :=
  of_checked01 (d := 6) (start := 77) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_077_ok

private theorem batch06_084_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 84 7 = true := by decide +kernel

private theorem batch06_084 : Covers01 6 matrixRows6 84 91 :=
  of_checked01 (d := 6) (start := 84) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_084_ok

private theorem batch06_091_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 91 7 = true := by decide +kernel

private theorem batch06_091 : Covers01 6 matrixRows6 91 98 :=
  of_checked01 (d := 6) (start := 91) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_091_ok

theorem rows06_049 : Covers01 6 matrixRows6 49 98 :=
  (join01_rows (join01_rows batch06_049 (join01_rows batch06_056 batch06_063)) (join01_rows (join01_rows batch06_070 batch06_077) (join01_rows batch06_084 batch06_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_049
