import LightBlock
import HourRows2
import RowJoin01
import WindowLink01
import CacheSecond02
import PriceData2

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch02_049_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 49 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_049 : Covers01 2 matrixRows2 49 56 :=
  of_checked01 (d := 2) (start := 49) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_049_ok

private theorem batch02_056_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 56 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_056 : Covers01 2 matrixRows2 56 63 :=
  of_checked01 (d := 2) (start := 56) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_056_ok

private theorem batch02_063_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 63 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_063 : Covers01 2 matrixRows2 63 70 :=
  of_checked01 (d := 2) (start := 63) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_063_ok

private theorem batch02_070_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 70 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_070 : Covers01 2 matrixRows2 70 77 :=
  of_checked01 (d := 2) (start := 70) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_070_ok

private theorem batch02_077_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 77 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_077 : Covers01 2 matrixRows2 77 84 :=
  of_checked01 (d := 2) (start := 77) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_077_ok

private theorem batch02_084_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 84 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_084 : Covers01 2 matrixRows2 84 91 :=
  of_checked01 (d := 2) (start := 84) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_084_ok

private theorem batch02_091_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 91 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_091 : Covers01 2 matrixRows2 91 98 :=
  of_checked01 (d := 2) (start := 91) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_091_ok

theorem rows02_049 : Covers01 2 matrixRows2 49 98 :=
  (join01_rows (join01_rows batch02_049 (join01_rows batch02_056 batch02_063)) (join01_rows (join01_rows batch02_070 batch02_077) (join01_rows batch02_084 batch02_091)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_049
