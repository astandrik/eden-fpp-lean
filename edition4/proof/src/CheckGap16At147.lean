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


private theorem batch16_147_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 147 4 = true := by decide +kernel

private theorem batch16_147 : Covers01 16 matrixRows16 147 151 :=
  of_checked01 (d := 16) (start := 147) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_147_ok

private theorem batch16_151_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 151 4 = true := by decide +kernel

private theorem batch16_151 : Covers01 16 matrixRows16 151 155 :=
  of_checked01 (d := 16) (start := 151) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_151_ok

private theorem batch16_155_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 155 4 = true := by decide +kernel

private theorem batch16_155 : Covers01 16 matrixRows16 155 159 :=
  of_checked01 (d := 16) (start := 155) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_155_ok

private theorem batch16_159_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 159 4 = true := by decide +kernel

private theorem batch16_159 : Covers01 16 matrixRows16 159 163 :=
  of_checked01 (d := 16) (start := 159) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_159_ok

private theorem batch16_163_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 163 4 = true := by decide +kernel

private theorem batch16_163 : Covers01 16 matrixRows16 163 167 :=
  of_checked01 (d := 16) (start := 163) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_163_ok

private theorem batch16_167_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 167 4 = true := by decide +kernel

private theorem batch16_167 : Covers01 16 matrixRows16 167 171 :=
  of_checked01 (d := 16) (start := 167) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_167_ok

private theorem batch16_171_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 171 4 = true := by decide +kernel

private theorem batch16_171 : Covers01 16 matrixRows16 171 175 :=
  of_checked01 (d := 16) (start := 171) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_171_ok

private theorem batch16_175_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 175 4 = true := by decide +kernel

private theorem batch16_175 : Covers01 16 matrixRows16 175 179 :=
  of_checked01 (d := 16) (start := 175) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_175_ok

private theorem batch16_179_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 179 4 = true := by decide +kernel

private theorem batch16_179 : Covers01 16 matrixRows16 179 183 :=
  of_checked01 (d := 16) (start := 179) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_179_ok

private theorem batch16_183_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 183 4 = true := by decide +kernel

private theorem batch16_183 : Covers01 16 matrixRows16 183 187 :=
  of_checked01 (d := 16) (start := 183) (n := 4) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_183_ok

private theorem batch16_187_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 187 2 = true := by decide +kernel

private theorem batch16_187 : Covers01 16 matrixRows16 187 189 :=
  of_checked01 (d := 16) (start := 187) (n := 2) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_187_ok

theorem rows16_147 : Covers01 16 matrixRows16 147 189 :=
  (join01_rows (join01_rows (join01_rows batch16_147 batch16_151) (join01_rows batch16_155 (join01_rows batch16_159 batch16_163))) (join01_rows (join01_rows batch16_167 (join01_rows batch16_171 batch16_175)) (join01_rows batch16_179 (join01_rows batch16_183 batch16_187))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_147
