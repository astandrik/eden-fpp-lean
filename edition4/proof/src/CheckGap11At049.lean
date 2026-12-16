import RowJoin01
import WindowLink01
import CacheSecond11
import PriceData11

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch11_049_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 49 7 = true := by decide +kernel

private theorem batch11_049 : Covers01 11 matrixRows11 49 56 :=
  of_checked01 (d := 11) (start := 49) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_049_ok

private theorem batch11_056_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 56 7 = true := by decide +kernel

private theorem batch11_056 : Covers01 11 matrixRows11 56 63 :=
  of_checked01 (d := 11) (start := 56) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_056_ok

private theorem batch11_063_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 63 7 = true := by decide +kernel

private theorem batch11_063 : Covers01 11 matrixRows11 63 70 :=
  of_checked01 (d := 11) (start := 63) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_063_ok

private theorem batch11_070_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 70 7 = true := by decide +kernel

private theorem batch11_070 : Covers01 11 matrixRows11 70 77 :=
  of_checked01 (d := 11) (start := 70) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_070_ok

private theorem batch11_077_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 77 7 = true := by decide +kernel

private theorem batch11_077 : Covers01 11 matrixRows11 77 84 :=
  of_checked01 (d := 11) (start := 77) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_077_ok

private theorem batch11_084_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 84 7 = true := by decide +kernel

private theorem batch11_084 : Covers01 11 matrixRows11 84 91 :=
  of_checked01 (d := 11) (start := 84) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_084_ok

private theorem batch11_091_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 91 7 = true := by decide +kernel

private theorem batch11_091 : Covers01 11 matrixRows11 91 98 :=
  of_checked01 (d := 11) (start := 91) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_091_ok

theorem rows11_049 : Covers01 11 matrixRows11 49 98 :=
  (join01_rows (join01_rows batch11_049 (join01_rows batch11_056 batch11_063)) (join01_rows (join01_rows batch11_070 batch11_077) (join01_rows batch11_084 batch11_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_049
