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


private theorem batch05_178_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 178 4 = true := by decide +kernel

private theorem batch05_178 : Covers01 5 matrixRows5 178 182 :=
  of_checked01 (d := 5) (start := 178) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_178_ok

private theorem batch05_182_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 182 4 = true := by decide +kernel

private theorem batch05_182 : Covers01 5 matrixRows5 182 186 :=
  of_checked01 (d := 5) (start := 182) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_182_ok

private theorem batch05_186_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 186 4 = true := by decide +kernel

private theorem batch05_186 : Covers01 5 matrixRows5 186 190 :=
  of_checked01 (d := 5) (start := 186) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_186_ok

private theorem batch05_190_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 190 4 = true := by decide +kernel

private theorem batch05_190 : Covers01 5 matrixRows5 190 194 :=
  of_checked01 (d := 5) (start := 190) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_190_ok

private theorem batch05_194_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 194 4 = true := by decide +kernel

private theorem batch05_194 : Covers01 5 matrixRows5 194 198 :=
  of_checked01 (d := 5) (start := 194) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_194_ok

private theorem batch05_198_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 198 4 = true := by decide +kernel

private theorem batch05_198 : Covers01 5 matrixRows5 198 202 :=
  of_checked01 (d := 5) (start := 198) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_198_ok

private theorem batch05_202_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 202 4 = true := by decide +kernel

private theorem batch05_202 : Covers01 5 matrixRows5 202 206 :=
  of_checked01 (d := 5) (start := 202) (n := 4) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_202_ok

private theorem batch05_206_ok :
    blockCheck01 matrixRows5 (reducedTarget 5 secondTable05) 206 3 = true := by decide +kernel

private theorem batch05_206 : Covers01 5 matrixRows5 206 209 :=
  of_checked01 (d := 5) (start := 206) (n := 3) (reducedTarget_correct 5 secondTable05 secondTable05_eq)
    (by decide) batch05_206_ok

theorem rows05_178 : Covers01 5 matrixRows5 178 209 :=
  (join01_rows (join01_rows (join01_rows batch05_178 batch05_182) (join01_rows batch05_186 batch05_190)) (join01_rows (join01_rows batch05_194 batch05_198) (join01_rows batch05_202 batch05_206)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows05_178
