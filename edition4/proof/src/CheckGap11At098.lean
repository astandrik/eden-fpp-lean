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


private theorem batch11_098_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 98 7 = true := by decide +kernel

private theorem batch11_098 : Covers01 11 matrixRows11 98 105 :=
  of_checked01 (d := 11) (start := 98) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_098_ok

private theorem batch11_105_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 105 7 = true := by decide +kernel

private theorem batch11_105 : Covers01 11 matrixRows11 105 112 :=
  of_checked01 (d := 11) (start := 105) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_105_ok

private theorem batch11_112_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 112 7 = true := by decide +kernel

private theorem batch11_112 : Covers01 11 matrixRows11 112 119 :=
  of_checked01 (d := 11) (start := 112) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_112_ok

private theorem batch11_119_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 119 7 = true := by decide +kernel

private theorem batch11_119 : Covers01 11 matrixRows11 119 126 :=
  of_checked01 (d := 11) (start := 119) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_119_ok

private theorem batch11_126_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 126 7 = true := by decide +kernel

private theorem batch11_126 : Covers01 11 matrixRows11 126 133 :=
  of_checked01 (d := 11) (start := 126) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_126_ok

private theorem batch11_133_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 133 7 = true := by decide +kernel

private theorem batch11_133 : Covers01 11 matrixRows11 133 140 :=
  of_checked01 (d := 11) (start := 133) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_133_ok

private theorem batch11_140_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 140 7 = true := by decide +kernel

private theorem batch11_140 : Covers01 11 matrixRows11 140 147 :=
  of_checked01 (d := 11) (start := 140) (n := 7) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_140_ok

theorem rows11_098 : Covers01 11 matrixRows11 98 147 :=
  (join01_rows (join01_rows batch11_098 (join01_rows batch11_105 batch11_112)) (join01_rows (join01_rows batch11_119 batch11_126) (join01_rows batch11_133 batch11_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_098
