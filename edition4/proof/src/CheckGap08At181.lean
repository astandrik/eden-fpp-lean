import RowJoin01
import WindowLink01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_181_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 181 4 = true := by decide +kernel

private theorem batch08_181 : Covers01 8 matrixRows8 181 185 :=
  of_checked01 (d := 8) (start := 181) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_181_ok

private theorem batch08_185_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 185 4 = true := by decide +kernel

private theorem batch08_185 : Covers01 8 matrixRows8 185 189 :=
  of_checked01 (d := 8) (start := 185) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_185_ok

private theorem batch08_189_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 189 4 = true := by decide +kernel

private theorem batch08_189 : Covers01 8 matrixRows8 189 193 :=
  of_checked01 (d := 8) (start := 189) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_189_ok

private theorem batch08_193_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 193 4 = true := by decide +kernel

private theorem batch08_193 : Covers01 8 matrixRows8 193 197 :=
  of_checked01 (d := 8) (start := 193) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_193_ok

private theorem batch08_197_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 197 4 = true := by decide +kernel

private theorem batch08_197 : Covers01 8 matrixRows8 197 201 :=
  of_checked01 (d := 8) (start := 197) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_197_ok

private theorem batch08_201_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 201 4 = true := by decide +kernel

private theorem batch08_201 : Covers01 8 matrixRows8 201 205 :=
  of_checked01 (d := 8) (start := 201) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_201_ok

private theorem batch08_205_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 205 4 = true := by decide +kernel

private theorem batch08_205 : Covers01 8 matrixRows8 205 209 :=
  of_checked01 (d := 8) (start := 205) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_205_ok

private theorem batch08_209_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 209 4 = true := by decide +kernel

private theorem batch08_209 : Covers01 8 matrixRows8 209 213 :=
  of_checked01 (d := 8) (start := 209) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_209_ok

private theorem batch08_213_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 213 2 = true := by decide +kernel

private theorem batch08_213 : Covers01 8 matrixRows8 213 215 :=
  of_checked01 (d := 8) (start := 213) (n := 2) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_213_ok

theorem rows08_181 : Covers01 8 matrixRows8 181 215 :=
  (join01_rows (join01_rows (join01_rows batch08_181 batch08_185) (join01_rows batch08_189 batch08_193)) (join01_rows (join01_rows batch08_197 batch08_201) (join01_rows batch08_205 (join01_rows batch08_209 batch08_213))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_181
