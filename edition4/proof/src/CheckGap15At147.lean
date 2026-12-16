import RowJoin01
import WindowLink01
import CacheSecond15
import PriceData15

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch15_147_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 147 4 = true := by decide +kernel

private theorem batch15_147 : Covers01 15 matrixRows15 147 151 :=
  of_checked01 (d := 15) (start := 147) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_147_ok

private theorem batch15_151_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 151 4 = true := by decide +kernel

private theorem batch15_151 : Covers01 15 matrixRows15 151 155 :=
  of_checked01 (d := 15) (start := 151) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_151_ok

private theorem batch15_155_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 155 4 = true := by decide +kernel

private theorem batch15_155 : Covers01 15 matrixRows15 155 159 :=
  of_checked01 (d := 15) (start := 155) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_155_ok

private theorem batch15_159_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 159 4 = true := by decide +kernel

private theorem batch15_159 : Covers01 15 matrixRows15 159 163 :=
  of_checked01 (d := 15) (start := 159) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_159_ok

private theorem batch15_163_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 163 4 = true := by decide +kernel

private theorem batch15_163 : Covers01 15 matrixRows15 163 167 :=
  of_checked01 (d := 15) (start := 163) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_163_ok

private theorem batch15_167_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 167 4 = true := by decide +kernel

private theorem batch15_167 : Covers01 15 matrixRows15 167 171 :=
  of_checked01 (d := 15) (start := 167) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_167_ok

private theorem batch15_171_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 171 4 = true := by decide +kernel

private theorem batch15_171 : Covers01 15 matrixRows15 171 175 :=
  of_checked01 (d := 15) (start := 171) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_171_ok

private theorem batch15_175_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 175 4 = true := by decide +kernel

private theorem batch15_175 : Covers01 15 matrixRows15 175 179 :=
  of_checked01 (d := 15) (start := 175) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_175_ok

private theorem batch15_179_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 179 4 = true := by decide +kernel

private theorem batch15_179 : Covers01 15 matrixRows15 179 183 :=
  of_checked01 (d := 15) (start := 179) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_179_ok

private theorem batch15_183_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 183 4 = true := by decide +kernel

private theorem batch15_183 : Covers01 15 matrixRows15 183 187 :=
  of_checked01 (d := 15) (start := 183) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_183_ok

private theorem batch15_187_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 187 1 = true := by decide +kernel

private theorem batch15_187 : Covers01 15 matrixRows15 187 188 :=
  of_checked01 (d := 15) (start := 187) (n := 1) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_187_ok

theorem rows15_147 : Covers01 15 matrixRows15 147 188 :=
  (join01_rows (join01_rows (join01_rows batch15_147 batch15_151) (join01_rows batch15_155 (join01_rows batch15_159 batch15_163))) (join01_rows (join01_rows batch15_167 (join01_rows batch15_171 batch15_175)) (join01_rows batch15_179 (join01_rows batch15_183 batch15_187))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_147
