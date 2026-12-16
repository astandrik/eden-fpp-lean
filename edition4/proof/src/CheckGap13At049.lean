import RowJoin01
import WindowLink01
import CacheSecond13
import PriceData13

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch13_049_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 49 7 = true := by decide +kernel

private theorem batch13_049 : Covers01 13 matrixRows13 49 56 :=
  of_checked01 (d := 13) (start := 49) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_049_ok

private theorem batch13_056_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 56 7 = true := by decide +kernel

private theorem batch13_056 : Covers01 13 matrixRows13 56 63 :=
  of_checked01 (d := 13) (start := 56) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_056_ok

private theorem batch13_063_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 63 7 = true := by decide +kernel

private theorem batch13_063 : Covers01 13 matrixRows13 63 70 :=
  of_checked01 (d := 13) (start := 63) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_063_ok

private theorem batch13_070_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 70 7 = true := by decide +kernel

private theorem batch13_070 : Covers01 13 matrixRows13 70 77 :=
  of_checked01 (d := 13) (start := 70) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_070_ok

private theorem batch13_077_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 77 7 = true := by decide +kernel

private theorem batch13_077 : Covers01 13 matrixRows13 77 84 :=
  of_checked01 (d := 13) (start := 77) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_077_ok

private theorem batch13_084_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 84 7 = true := by decide +kernel

private theorem batch13_084 : Covers01 13 matrixRows13 84 91 :=
  of_checked01 (d := 13) (start := 84) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_084_ok

private theorem batch13_091_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 91 7 = true := by decide +kernel

private theorem batch13_091 : Covers01 13 matrixRows13 91 98 :=
  of_checked01 (d := 13) (start := 91) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_091_ok

theorem rows13_049 : Covers01 13 matrixRows13 49 98 :=
  (join01_rows (join01_rows batch13_049 (join01_rows batch13_056 batch13_063)) (join01_rows (join01_rows batch13_070 batch13_077) (join01_rows batch13_084 batch13_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_049
