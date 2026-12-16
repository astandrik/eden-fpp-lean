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


private theorem batch13_147_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 147 4 = true := by decide +kernel

private theorem batch13_147 : Covers01 13 matrixRows13 147 151 :=
  of_checked01 (d := 13) (start := 147) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_147_ok

private theorem batch13_151_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 151 4 = true := by decide +kernel

private theorem batch13_151 : Covers01 13 matrixRows13 151 155 :=
  of_checked01 (d := 13) (start := 151) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_151_ok

private theorem batch13_155_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 155 4 = true := by decide +kernel

private theorem batch13_155 : Covers01 13 matrixRows13 155 159 :=
  of_checked01 (d := 13) (start := 155) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_155_ok

private theorem batch13_159_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 159 4 = true := by decide +kernel

private theorem batch13_159 : Covers01 13 matrixRows13 159 163 :=
  of_checked01 (d := 13) (start := 159) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_159_ok

private theorem batch13_163_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 163 4 = true := by decide +kernel

private theorem batch13_163 : Covers01 13 matrixRows13 163 167 :=
  of_checked01 (d := 13) (start := 163) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_163_ok

private theorem batch13_167_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 167 4 = true := by decide +kernel

private theorem batch13_167 : Covers01 13 matrixRows13 167 171 :=
  of_checked01 (d := 13) (start := 167) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_167_ok

private theorem batch13_171_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 171 4 = true := by decide +kernel

private theorem batch13_171 : Covers01 13 matrixRows13 171 175 :=
  of_checked01 (d := 13) (start := 171) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_171_ok

private theorem batch13_175_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 175 4 = true := by decide +kernel

private theorem batch13_175 : Covers01 13 matrixRows13 175 179 :=
  of_checked01 (d := 13) (start := 175) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_175_ok

private theorem batch13_179_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 179 4 = true := by decide +kernel

private theorem batch13_179 : Covers01 13 matrixRows13 179 183 :=
  of_checked01 (d := 13) (start := 179) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_179_ok

private theorem batch13_183_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 183 3 = true := by decide +kernel

private theorem batch13_183 : Covers01 13 matrixRows13 183 186 :=
  of_checked01 (d := 13) (start := 183) (n := 3) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_183_ok

theorem rows13_147 : Covers01 13 matrixRows13 147 186 :=
  (join01_rows (join01_rows (join01_rows batch13_147 batch13_151) (join01_rows batch13_155 (join01_rows batch13_159 batch13_163))) (join01_rows (join01_rows batch13_167 batch13_171) (join01_rows batch13_175 (join01_rows batch13_179 batch13_183))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_147
