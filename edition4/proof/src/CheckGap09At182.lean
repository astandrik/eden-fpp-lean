import RowJoin01
import WindowLink01
import CacheSecond09
import PriceData9

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch09_182_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 182 4 = true := by decide +kernel

private theorem batch09_182 : Covers01 9 matrixRows9 182 186 :=
  of_checked01 (d := 9) (start := 182) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_182_ok

private theorem batch09_186_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 186 4 = true := by decide +kernel

private theorem batch09_186 : Covers01 9 matrixRows9 186 190 :=
  of_checked01 (d := 9) (start := 186) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_186_ok

private theorem batch09_190_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 190 4 = true := by decide +kernel

private theorem batch09_190 : Covers01 9 matrixRows9 190 194 :=
  of_checked01 (d := 9) (start := 190) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_190_ok

private theorem batch09_194_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 194 4 = true := by decide +kernel

private theorem batch09_194 : Covers01 9 matrixRows9 194 198 :=
  of_checked01 (d := 9) (start := 194) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_194_ok

private theorem batch09_198_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 198 4 = true := by decide +kernel

private theorem batch09_198 : Covers01 9 matrixRows9 198 202 :=
  of_checked01 (d := 9) (start := 198) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_198_ok

private theorem batch09_202_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 202 4 = true := by decide +kernel

private theorem batch09_202 : Covers01 9 matrixRows9 202 206 :=
  of_checked01 (d := 9) (start := 202) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_202_ok

private theorem batch09_206_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 206 4 = true := by decide +kernel

private theorem batch09_206 : Covers01 9 matrixRows9 206 210 :=
  of_checked01 (d := 9) (start := 206) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_206_ok

private theorem batch09_210_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 210 4 = true := by decide +kernel

private theorem batch09_210 : Covers01 9 matrixRows9 210 214 :=
  of_checked01 (d := 9) (start := 210) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_210_ok

private theorem batch09_214_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 214 3 = true := by decide +kernel

private theorem batch09_214 : Covers01 9 matrixRows9 214 217 :=
  of_checked01 (d := 9) (start := 214) (n := 3) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_214_ok

theorem rows09_182 : Covers01 9 matrixRows9 182 217 :=
  (join01_rows (join01_rows (join01_rows batch09_182 batch09_186) (join01_rows batch09_190 batch09_194)) (join01_rows (join01_rows batch09_198 batch09_202) (join01_rows batch09_206 (join01_rows batch09_210 batch09_214))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_182
