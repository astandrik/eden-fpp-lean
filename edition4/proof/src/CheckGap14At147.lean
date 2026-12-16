import RowJoin01
import WindowLink01
import CacheSecond14
import PriceData14

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch14_147_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 147 4 = true := by decide +kernel

private theorem batch14_147 : Covers01 14 matrixRows14 147 151 :=
  of_checked01 (d := 14) (start := 147) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_147_ok

private theorem batch14_151_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 151 4 = true := by decide +kernel

private theorem batch14_151 : Covers01 14 matrixRows14 151 155 :=
  of_checked01 (d := 14) (start := 151) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_151_ok

private theorem batch14_155_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 155 4 = true := by decide +kernel

private theorem batch14_155 : Covers01 14 matrixRows14 155 159 :=
  of_checked01 (d := 14) (start := 155) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_155_ok

private theorem batch14_159_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 159 4 = true := by decide +kernel

private theorem batch14_159 : Covers01 14 matrixRows14 159 163 :=
  of_checked01 (d := 14) (start := 159) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_159_ok

private theorem batch14_163_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 163 4 = true := by decide +kernel

private theorem batch14_163 : Covers01 14 matrixRows14 163 167 :=
  of_checked01 (d := 14) (start := 163) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_163_ok

private theorem batch14_167_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 167 4 = true := by decide +kernel

private theorem batch14_167 : Covers01 14 matrixRows14 167 171 :=
  of_checked01 (d := 14) (start := 167) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_167_ok

private theorem batch14_171_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 171 4 = true := by decide +kernel

private theorem batch14_171 : Covers01 14 matrixRows14 171 175 :=
  of_checked01 (d := 14) (start := 171) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_171_ok

private theorem batch14_175_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 175 4 = true := by decide +kernel

private theorem batch14_175 : Covers01 14 matrixRows14 175 179 :=
  of_checked01 (d := 14) (start := 175) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_175_ok

private theorem batch14_179_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 179 4 = true := by decide +kernel

private theorem batch14_179 : Covers01 14 matrixRows14 179 183 :=
  of_checked01 (d := 14) (start := 179) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_179_ok

private theorem batch14_183_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 183 4 = true := by decide +kernel

private theorem batch14_183 : Covers01 14 matrixRows14 183 187 :=
  of_checked01 (d := 14) (start := 183) (n := 4) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_183_ok

theorem rows14_147 : Covers01 14 matrixRows14 147 187 :=
  (join01_rows (join01_rows (join01_rows batch14_147 batch14_151) (join01_rows batch14_155 (join01_rows batch14_159 batch14_163))) (join01_rows (join01_rows batch14_167 batch14_171) (join01_rows batch14_175 (join01_rows batch14_179 batch14_183))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_147
