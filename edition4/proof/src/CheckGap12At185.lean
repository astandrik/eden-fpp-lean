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


private theorem batch12_185_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 185 4 = true := by decide +kernel

private theorem batch12_185 : Covers01 12 matrixRows12 185 189 :=
  of_checked01 (d := 12) (start := 185) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_185_ok

private theorem batch12_189_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 189 4 = true := by decide +kernel

private theorem batch12_189 : Covers01 12 matrixRows12 189 193 :=
  of_checked01 (d := 12) (start := 189) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_189_ok

private theorem batch12_193_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 193 4 = true := by decide +kernel

private theorem batch12_193 : Covers01 12 matrixRows12 193 197 :=
  of_checked01 (d := 12) (start := 193) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_193_ok

private theorem batch12_197_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 197 4 = true := by decide +kernel

private theorem batch12_197 : Covers01 12 matrixRows12 197 201 :=
  of_checked01 (d := 12) (start := 197) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_197_ok

private theorem batch12_201_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 201 4 = true := by decide +kernel

private theorem batch12_201 : Covers01 12 matrixRows12 201 205 :=
  of_checked01 (d := 12) (start := 201) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_201_ok

private theorem batch12_205_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 205 4 = true := by decide +kernel

private theorem batch12_205 : Covers01 12 matrixRows12 205 209 :=
  of_checked01 (d := 12) (start := 205) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_205_ok

private theorem batch12_209_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 209 4 = true := by decide +kernel

private theorem batch12_209 : Covers01 12 matrixRows12 209 213 :=
  of_checked01 (d := 12) (start := 209) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_209_ok

private theorem batch12_213_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 213 4 = true := by decide +kernel

private theorem batch12_213 : Covers01 12 matrixRows12 213 217 :=
  of_checked01 (d := 12) (start := 213) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_213_ok

private theorem batch12_217_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 217 4 = true := by decide +kernel

private theorem batch12_217 : Covers01 12 matrixRows12 217 221 :=
  of_checked01 (d := 12) (start := 217) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_217_ok

private theorem batch12_221_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 221 2 = true := by decide +kernel

private theorem batch12_221 : Covers01 12 matrixRows12 221 223 :=
  of_checked01 (d := 12) (start := 221) (n := 2) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_221_ok

theorem rows12_185 : Covers01 12 matrixRows12 185 223 :=
  (join01_rows (join01_rows (join01_rows batch12_185 batch12_189) (join01_rows batch12_193 (join01_rows batch12_197 batch12_201))) (join01_rows (join01_rows batch12_205 batch12_209) (join01_rows batch12_213 (join01_rows batch12_217 batch12_221))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_185
