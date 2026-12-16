import RowJoin01
import WindowLink01
import CacheSecond16
import PriceData16

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch16_189_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 189 4 = true := by decide +kernel

private theorem batch16_189 : Covers01 16 matrixRows16 189 193 :=
  of_checked01 (d := 16) (start := 189) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_189_ok

private theorem batch16_193_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 193 4 = true := by decide +kernel

private theorem batch16_193 : Covers01 16 matrixRows16 193 197 :=
  of_checked01 (d := 16) (start := 193) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_193_ok

private theorem batch16_197_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 197 4 = true := by decide +kernel

private theorem batch16_197 : Covers01 16 matrixRows16 197 201 :=
  of_checked01 (d := 16) (start := 197) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_197_ok

private theorem batch16_201_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 201 4 = true := by decide +kernel

private theorem batch16_201 : Covers01 16 matrixRows16 201 205 :=
  of_checked01 (d := 16) (start := 201) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_201_ok

private theorem batch16_205_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 205 4 = true := by decide +kernel

private theorem batch16_205 : Covers01 16 matrixRows16 205 209 :=
  of_checked01 (d := 16) (start := 205) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_205_ok

private theorem batch16_209_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 209 4 = true := by decide +kernel

private theorem batch16_209 : Covers01 16 matrixRows16 209 213 :=
  of_checked01 (d := 16) (start := 209) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_209_ok

private theorem batch16_213_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 213 4 = true := by decide +kernel

private theorem batch16_213 : Covers01 16 matrixRows16 213 217 :=
  of_checked01 (d := 16) (start := 213) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_213_ok

private theorem batch16_217_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 217 4 = true := by decide +kernel

private theorem batch16_217 : Covers01 16 matrixRows16 217 221 :=
  of_checked01 (d := 16) (start := 217) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_217_ok

private theorem batch16_221_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 221 4 = true := by decide +kernel

private theorem batch16_221 : Covers01 16 matrixRows16 221 225 :=
  of_checked01 (d := 16) (start := 221) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_221_ok

private theorem batch16_225_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 225 4 = true := by decide +kernel

private theorem batch16_225 : Covers01 16 matrixRows16 225 229 :=
  of_checked01 (d := 16) (start := 225) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_225_ok

private theorem batch16_229_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 229 2 = true := by decide +kernel

private theorem batch16_229 : Covers01 16 matrixRows16 229 231 :=
  of_checked01 (d := 16) (start := 229) (n := 2) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_229_ok

theorem rows16_189 : Covers01 16 matrixRows16 189 231 :=
  (join01_rows (join01_rows (join01_rows batch16_189 batch16_193) (join01_rows batch16_197 (join01_rows batch16_201 batch16_205))) (join01_rows (join01_rows batch16_209 (join01_rows batch16_213 batch16_217)) (join01_rows batch16_221 (join01_rows batch16_225 batch16_229))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_189
