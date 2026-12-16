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


private theorem batch08_147_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 147 4 = true := by decide +kernel

private theorem batch08_147 : Covers01 8 matrixRows8 147 151 :=
  of_checked01 (d := 8) (start := 147) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_147_ok

private theorem batch08_151_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 151 4 = true := by decide +kernel

private theorem batch08_151 : Covers01 8 matrixRows8 151 155 :=
  of_checked01 (d := 8) (start := 151) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_151_ok

private theorem batch08_155_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 155 4 = true := by decide +kernel

private theorem batch08_155 : Covers01 8 matrixRows8 155 159 :=
  of_checked01 (d := 8) (start := 155) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_155_ok

private theorem batch08_159_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 159 4 = true := by decide +kernel

private theorem batch08_159 : Covers01 8 matrixRows8 159 163 :=
  of_checked01 (d := 8) (start := 159) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_159_ok

private theorem batch08_163_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 163 4 = true := by decide +kernel

private theorem batch08_163 : Covers01 8 matrixRows8 163 167 :=
  of_checked01 (d := 8) (start := 163) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_163_ok

private theorem batch08_167_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 167 4 = true := by decide +kernel

private theorem batch08_167 : Covers01 8 matrixRows8 167 171 :=
  of_checked01 (d := 8) (start := 167) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_167_ok

private theorem batch08_171_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 171 4 = true := by decide +kernel

private theorem batch08_171 : Covers01 8 matrixRows8 171 175 :=
  of_checked01 (d := 8) (start := 171) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_171_ok

private theorem batch08_175_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 175 4 = true := by decide +kernel

private theorem batch08_175 : Covers01 8 matrixRows8 175 179 :=
  of_checked01 (d := 8) (start := 175) (n := 4) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_175_ok

private theorem batch08_179_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 179 2 = true := by decide +kernel

private theorem batch08_179 : Covers01 8 matrixRows8 179 181 :=
  of_checked01 (d := 8) (start := 179) (n := 2) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_179_ok

theorem rows08_147 : Covers01 8 matrixRows8 147 181 :=
  (join01_rows (join01_rows (join01_rows batch08_147 batch08_151) (join01_rows batch08_155 batch08_159)) (join01_rows (join01_rows batch08_163 batch08_167) (join01_rows batch08_171 (join01_rows batch08_175 batch08_179))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_147
