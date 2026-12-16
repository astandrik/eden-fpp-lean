import RowJoin01
import WindowLink01
import CacheSecond05
import PriceData5

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch05_098_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 98 7 = true := by decide +kernel

private theorem batch05_098 : Covers01 5 matrixRows5 98 105 :=
  of_checked01 (d := 5) (start := 98) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_098_ok

private theorem batch05_105_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 105 7 = true := by decide +kernel

private theorem batch05_105 : Covers01 5 matrixRows5 105 112 :=
  of_checked01 (d := 5) (start := 105) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_105_ok

private theorem batch05_112_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 112 7 = true := by decide +kernel

private theorem batch05_112 : Covers01 5 matrixRows5 112 119 :=
  of_checked01 (d := 5) (start := 112) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_112_ok

private theorem batch05_119_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 119 7 = true := by decide +kernel

private theorem batch05_119 : Covers01 5 matrixRows5 119 126 :=
  of_checked01 (d := 5) (start := 119) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_119_ok

private theorem batch05_126_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 126 7 = true := by decide +kernel

private theorem batch05_126 : Covers01 5 matrixRows5 126 133 :=
  of_checked01 (d := 5) (start := 126) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_126_ok

private theorem batch05_133_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 133 7 = true := by decide +kernel

private theorem batch05_133 : Covers01 5 matrixRows5 133 140 :=
  of_checked01 (d := 5) (start := 133) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_133_ok

private theorem batch05_140_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 140 7 = true := by decide +kernel

private theorem batch05_140 : Covers01 5 matrixRows5 140 147 :=
  of_checked01 (d := 5) (start := 140) (n := 7) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_140_ok

theorem rows05_098 : Covers01 5 matrixRows5 98 147 :=
  (join01_rows (join01_rows batch05_098 (join01_rows batch05_105 batch05_112)) (join01_rows (join01_rows batch05_119 batch05_126) (join01_rows batch05_133 batch05_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_098
