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


private theorem batch11_000_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 0 7 = true := by decide +kernel

private theorem batch11_000 : Covers01 11 matrixRows11 0 7 :=
  of_checked01 (d := 11) (start := 0) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_000_ok

private theorem batch11_007_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 7 7 = true := by decide +kernel

private theorem batch11_007 : Covers01 11 matrixRows11 7 14 :=
  of_checked01 (d := 11) (start := 7) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_007_ok

private theorem batch11_014_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 14 7 = true := by decide +kernel

private theorem batch11_014 : Covers01 11 matrixRows11 14 21 :=
  of_checked01 (d := 11) (start := 14) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_014_ok

private theorem batch11_021_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 21 7 = true := by decide +kernel

private theorem batch11_021 : Covers01 11 matrixRows11 21 28 :=
  of_checked01 (d := 11) (start := 21) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_021_ok

private theorem batch11_028_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 28 7 = true := by decide +kernel

private theorem batch11_028 : Covers01 11 matrixRows11 28 35 :=
  of_checked01 (d := 11) (start := 28) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_028_ok

private theorem batch11_035_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 35 7 = true := by decide +kernel

private theorem batch11_035 : Covers01 11 matrixRows11 35 42 :=
  of_checked01 (d := 11) (start := 35) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_035_ok

private theorem batch11_042_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 42 7 = true := by decide +kernel

private theorem batch11_042 : Covers01 11 matrixRows11 42 49 :=
  of_checked01 (d := 11) (start := 42) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_042_ok

theorem rows11_000 : Covers01 11 matrixRows11 0 49 :=
  (join01_rows (join01_rows batch11_000 (join01_rows batch11_007 batch11_014)) (join01_rows (join01_rows batch11_021 batch11_028) (join01_rows batch11_035 batch11_042)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_000
