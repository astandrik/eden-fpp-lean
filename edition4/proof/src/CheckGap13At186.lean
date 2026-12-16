import RowJoin01
import WindowLink01
import CacheSecond13
import PriceData13

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch13_186_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 186 4 = true := by decide +kernel

private theorem batch13_186 : Covers01 13 matrixRows13 186 190 :=
  of_checked01 (d := 13) (start := 186) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_186_ok

private theorem batch13_190_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 190 4 = true := by decide +kernel

private theorem batch13_190 : Covers01 13 matrixRows13 190 194 :=
  of_checked01 (d := 13) (start := 190) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_190_ok

private theorem batch13_194_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 194 4 = true := by decide +kernel

private theorem batch13_194 : Covers01 13 matrixRows13 194 198 :=
  of_checked01 (d := 13) (start := 194) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_194_ok

private theorem batch13_198_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 198 4 = true := by decide +kernel

private theorem batch13_198 : Covers01 13 matrixRows13 198 202 :=
  of_checked01 (d := 13) (start := 198) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_198_ok

private theorem batch13_202_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 202 4 = true := by decide +kernel

private theorem batch13_202 : Covers01 13 matrixRows13 202 206 :=
  of_checked01 (d := 13) (start := 202) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_202_ok

private theorem batch13_206_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 206 4 = true := by decide +kernel

private theorem batch13_206 : Covers01 13 matrixRows13 206 210 :=
  of_checked01 (d := 13) (start := 206) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_206_ok

private theorem batch13_210_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 210 4 = true := by decide +kernel

private theorem batch13_210 : Covers01 13 matrixRows13 210 214 :=
  of_checked01 (d := 13) (start := 210) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_210_ok

private theorem batch13_214_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 214 4 = true := by decide +kernel

private theorem batch13_214 : Covers01 13 matrixRows13 214 218 :=
  of_checked01 (d := 13) (start := 214) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_214_ok

private theorem batch13_218_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 218 4 = true := by decide +kernel

private theorem batch13_218 : Covers01 13 matrixRows13 218 222 :=
  of_checked01 (d := 13) (start := 218) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_218_ok

private theorem batch13_222_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 222 3 = true := by decide +kernel

private theorem batch13_222 : Covers01 13 matrixRows13 222 225 :=
  of_checked01 (d := 13) (start := 222) (n := 3) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_222_ok

theorem rows13_186 : Covers01 13 matrixRows13 186 225 :=
  (join01_rows (join01_rows (join01_rows batch13_186 batch13_190) (join01_rows batch13_194 (join01_rows batch13_198 batch13_202))) (join01_rows (join01_rows batch13_206 batch13_210) (join01_rows batch13_214 (join01_rows batch13_218 batch13_222))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_186
