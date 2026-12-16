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


private theorem batch12_049_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 49 7 = true := by decide +kernel

private theorem batch12_049 : Covers01 12 matrixRows12 49 56 :=
  of_checked01 (d := 12) (start := 49) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_049_ok

private theorem batch12_056_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 56 7 = true := by decide +kernel

private theorem batch12_056 : Covers01 12 matrixRows12 56 63 :=
  of_checked01 (d := 12) (start := 56) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_056_ok

private theorem batch12_063_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 63 7 = true := by decide +kernel

private theorem batch12_063 : Covers01 12 matrixRows12 63 70 :=
  of_checked01 (d := 12) (start := 63) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_063_ok

private theorem batch12_070_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 70 7 = true := by decide +kernel

private theorem batch12_070 : Covers01 12 matrixRows12 70 77 :=
  of_checked01 (d := 12) (start := 70) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_070_ok

private theorem batch12_077_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 77 7 = true := by decide +kernel

private theorem batch12_077 : Covers01 12 matrixRows12 77 84 :=
  of_checked01 (d := 12) (start := 77) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_077_ok

private theorem batch12_084_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 84 7 = true := by decide +kernel

private theorem batch12_084 : Covers01 12 matrixRows12 84 91 :=
  of_checked01 (d := 12) (start := 84) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_084_ok

private theorem batch12_091_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 91 7 = true := by decide +kernel

private theorem batch12_091 : Covers01 12 matrixRows12 91 98 :=
  of_checked01 (d := 12) (start := 91) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_091_ok

theorem rows12_049 : Covers01 12 matrixRows12 49 98 :=
  (join01_rows (join01_rows batch12_049 (join01_rows batch12_056 batch12_063)) (join01_rows (join01_rows batch12_070 batch12_077) (join01_rows batch12_084 batch12_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_049
