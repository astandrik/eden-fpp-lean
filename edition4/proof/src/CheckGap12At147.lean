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


private theorem batch12_147_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 147 4 = true := by decide +kernel

private theorem batch12_147 : Covers01 12 matrixRows12 147 151 :=
  of_checked01 (d := 12) (start := 147) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_147_ok

private theorem batch12_151_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 151 4 = true := by decide +kernel

private theorem batch12_151 : Covers01 12 matrixRows12 151 155 :=
  of_checked01 (d := 12) (start := 151) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_151_ok

private theorem batch12_155_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 155 4 = true := by decide +kernel

private theorem batch12_155 : Covers01 12 matrixRows12 155 159 :=
  of_checked01 (d := 12) (start := 155) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_155_ok

private theorem batch12_159_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 159 4 = true := by decide +kernel

private theorem batch12_159 : Covers01 12 matrixRows12 159 163 :=
  of_checked01 (d := 12) (start := 159) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_159_ok

private theorem batch12_163_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 163 4 = true := by decide +kernel

private theorem batch12_163 : Covers01 12 matrixRows12 163 167 :=
  of_checked01 (d := 12) (start := 163) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_163_ok

private theorem batch12_167_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 167 4 = true := by decide +kernel

private theorem batch12_167 : Covers01 12 matrixRows12 167 171 :=
  of_checked01 (d := 12) (start := 167) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_167_ok

private theorem batch12_171_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 171 4 = true := by decide +kernel

private theorem batch12_171 : Covers01 12 matrixRows12 171 175 :=
  of_checked01 (d := 12) (start := 171) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_171_ok

private theorem batch12_175_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 175 4 = true := by decide +kernel

private theorem batch12_175 : Covers01 12 matrixRows12 175 179 :=
  of_checked01 (d := 12) (start := 175) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_175_ok

private theorem batch12_179_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 179 4 = true := by decide +kernel

private theorem batch12_179 : Covers01 12 matrixRows12 179 183 :=
  of_checked01 (d := 12) (start := 179) (n := 4) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_179_ok

private theorem batch12_183_ok :
    blockCheck01 matrixRows12 (reducedTarget 12 secondTable12) 183 2 = true := by decide +kernel

private theorem batch12_183 : Covers01 12 matrixRows12 183 185 :=
  of_checked01 (d := 12) (start := 183) (n := 2) (reducedTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_183_ok

theorem rows12_147 : Covers01 12 matrixRows12 147 185 :=
  (join01_rows (join01_rows (join01_rows batch12_147 batch12_151) (join01_rows batch12_155 (join01_rows batch12_159 batch12_163))) (join01_rows (join01_rows batch12_167 batch12_171) (join01_rows batch12_175 (join01_rows batch12_179 batch12_183))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_147
