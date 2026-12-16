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


private theorem batch05_147_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 147 4 = true := by decide +kernel

private theorem batch05_147 : Covers01 5 matrixRows5 147 151 :=
  of_checked01 (d := 5) (start := 147) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_147_ok

private theorem batch05_151_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 151 4 = true := by decide +kernel

private theorem batch05_151 : Covers01 5 matrixRows5 151 155 :=
  of_checked01 (d := 5) (start := 151) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_151_ok

private theorem batch05_155_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 155 4 = true := by decide +kernel

private theorem batch05_155 : Covers01 5 matrixRows5 155 159 :=
  of_checked01 (d := 5) (start := 155) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_155_ok

private theorem batch05_159_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 159 4 = true := by decide +kernel

private theorem batch05_159 : Covers01 5 matrixRows5 159 163 :=
  of_checked01 (d := 5) (start := 159) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_159_ok

private theorem batch05_163_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 163 4 = true := by decide +kernel

private theorem batch05_163 : Covers01 5 matrixRows5 163 167 :=
  of_checked01 (d := 5) (start := 163) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_163_ok

private theorem batch05_167_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 167 4 = true := by decide +kernel

private theorem batch05_167 : Covers01 5 matrixRows5 167 171 :=
  of_checked01 (d := 5) (start := 167) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_167_ok

private theorem batch05_171_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 171 4 = true := by decide +kernel

private theorem batch05_171 : Covers01 5 matrixRows5 171 175 :=
  of_checked01 (d := 5) (start := 171) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_171_ok

private theorem batch05_175_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 175 3 = true := by decide +kernel

private theorem batch05_175 : Covers01 5 matrixRows5 175 178 :=
  of_checked01 (d := 5) (start := 175) (n := 3) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_175_ok

theorem rows05_147 : Covers01 5 matrixRows5 147 178 :=
  (join01_rows (join01_rows (join01_rows batch05_147 batch05_151) (join01_rows batch05_155 batch05_159)) (join01_rows (join01_rows batch05_163 batch05_167) (join01_rows batch05_171 batch05_175)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_147
