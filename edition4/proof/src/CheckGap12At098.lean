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


private theorem batch12_098_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 98 7 = true := by decide +kernel

private theorem batch12_098 : Covers01 12 matrixRows12 98 105 :=
  of_checked01 (d := 12) (start := 98) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_098_ok

private theorem batch12_105_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 105 7 = true := by decide +kernel

private theorem batch12_105 : Covers01 12 matrixRows12 105 112 :=
  of_checked01 (d := 12) (start := 105) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_105_ok

private theorem batch12_112_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 112 7 = true := by decide +kernel

private theorem batch12_112 : Covers01 12 matrixRows12 112 119 :=
  of_checked01 (d := 12) (start := 112) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_112_ok

private theorem batch12_119_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 119 7 = true := by decide +kernel

private theorem batch12_119 : Covers01 12 matrixRows12 119 126 :=
  of_checked01 (d := 12) (start := 119) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_119_ok

private theorem batch12_126_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 126 7 = true := by decide +kernel

private theorem batch12_126 : Covers01 12 matrixRows12 126 133 :=
  of_checked01 (d := 12) (start := 126) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_126_ok

private theorem batch12_133_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 133 7 = true := by decide +kernel

private theorem batch12_133 : Covers01 12 matrixRows12 133 140 :=
  of_checked01 (d := 12) (start := 133) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_133_ok

private theorem batch12_140_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 140 7 = true := by decide +kernel

private theorem batch12_140 : Covers01 12 matrixRows12 140 147 :=
  of_checked01 (d := 12) (start := 140) (n := 7) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_140_ok

theorem rows12_098 : Covers01 12 matrixRows12 98 147 :=
  (join01_rows (join01_rows batch12_098 (join01_rows batch12_105 batch12_112)) (join01_rows (join01_rows batch12_119 batch12_126) (join01_rows batch12_133 batch12_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_098
