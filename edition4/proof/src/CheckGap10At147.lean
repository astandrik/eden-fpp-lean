import RowJoin01
import WindowLink01
import CacheSecond10
import PriceData10

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch10_147_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 147 4 = true := by decide +kernel

private theorem batch10_147 : Covers01 10 matrixRows10 147 151 :=
  of_checked01 (d := 10) (start := 147) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_147_ok

private theorem batch10_151_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 151 4 = true := by decide +kernel

private theorem batch10_151 : Covers01 10 matrixRows10 151 155 :=
  of_checked01 (d := 10) (start := 151) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_151_ok

private theorem batch10_155_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 155 4 = true := by decide +kernel

private theorem batch10_155 : Covers01 10 matrixRows10 155 159 :=
  of_checked01 (d := 10) (start := 155) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_155_ok

private theorem batch10_159_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 159 4 = true := by decide +kernel

private theorem batch10_159 : Covers01 10 matrixRows10 159 163 :=
  of_checked01 (d := 10) (start := 159) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_159_ok

private theorem batch10_163_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 163 4 = true := by decide +kernel

private theorem batch10_163 : Covers01 10 matrixRows10 163 167 :=
  of_checked01 (d := 10) (start := 163) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_163_ok

private theorem batch10_167_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 167 4 = true := by decide +kernel

private theorem batch10_167 : Covers01 10 matrixRows10 167 171 :=
  of_checked01 (d := 10) (start := 167) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_167_ok

private theorem batch10_171_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 171 4 = true := by decide +kernel

private theorem batch10_171 : Covers01 10 matrixRows10 171 175 :=
  of_checked01 (d := 10) (start := 171) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_171_ok

private theorem batch10_175_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 175 4 = true := by decide +kernel

private theorem batch10_175 : Covers01 10 matrixRows10 175 179 :=
  of_checked01 (d := 10) (start := 175) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_175_ok

private theorem batch10_179_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 179 4 = true := by decide +kernel

private theorem batch10_179 : Covers01 10 matrixRows10 179 183 :=
  of_checked01 (d := 10) (start := 179) (n := 4) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_179_ok

theorem rows10_147 : Covers01 10 matrixRows10 147 183 :=
  (join01_rows (join01_rows (join01_rows batch10_147 batch10_151) (join01_rows batch10_155 batch10_159)) (join01_rows (join01_rows batch10_163 batch10_167) (join01_rows batch10_171 (join01_rows batch10_175 batch10_179))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_147
