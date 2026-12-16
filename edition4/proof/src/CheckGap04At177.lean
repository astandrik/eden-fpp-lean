import RowJoin01
import WindowLink01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_177_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 177 4 = true := by decide +kernel

private theorem batch04_177 : Covers01 4 matrixRows4 177 181 :=
  of_checked01 (d := 4) (start := 177) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_177_ok

private theorem batch04_181_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 181 4 = true := by decide +kernel

private theorem batch04_181 : Covers01 4 matrixRows4 181 185 :=
  of_checked01 (d := 4) (start := 181) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_181_ok

private theorem batch04_185_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 185 4 = true := by decide +kernel

private theorem batch04_185 : Covers01 4 matrixRows4 185 189 :=
  of_checked01 (d := 4) (start := 185) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_185_ok

private theorem batch04_189_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 189 4 = true := by decide +kernel

private theorem batch04_189 : Covers01 4 matrixRows4 189 193 :=
  of_checked01 (d := 4) (start := 189) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_189_ok

private theorem batch04_193_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 193 4 = true := by decide +kernel

private theorem batch04_193 : Covers01 4 matrixRows4 193 197 :=
  of_checked01 (d := 4) (start := 193) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_193_ok

private theorem batch04_197_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 197 4 = true := by decide +kernel

private theorem batch04_197 : Covers01 4 matrixRows4 197 201 :=
  of_checked01 (d := 4) (start := 197) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_197_ok

private theorem batch04_201_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 201 4 = true := by decide +kernel

private theorem batch04_201 : Covers01 4 matrixRows4 201 205 :=
  of_checked01 (d := 4) (start := 201) (n := 4) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_201_ok

private theorem batch04_205_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 205 2 = true := by decide +kernel

private theorem batch04_205 : Covers01 4 matrixRows4 205 207 :=
  of_checked01 (d := 4) (start := 205) (n := 2) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_205_ok

theorem rows04_177 : Covers01 4 matrixRows4 177 207 :=
  (join01_rows (join01_rows (join01_rows batch04_177 batch04_181) (join01_rows batch04_185 batch04_189)) (join01_rows (join01_rows batch04_193 batch04_197) (join01_rows batch04_201 batch04_205)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_177
