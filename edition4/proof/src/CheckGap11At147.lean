import RowJoin01
import WindowLink01
import CacheSecond11
import PriceData11

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch11_147_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 147 4 = true := by decide +kernel

private theorem batch11_147 : Covers01 11 matrixRows11 147 151 :=
  of_checked01 (d := 11) (start := 147) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_147_ok

private theorem batch11_151_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 151 4 = true := by decide +kernel

private theorem batch11_151 : Covers01 11 matrixRows11 151 155 :=
  of_checked01 (d := 11) (start := 151) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_151_ok

private theorem batch11_155_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 155 4 = true := by decide +kernel

private theorem batch11_155 : Covers01 11 matrixRows11 155 159 :=
  of_checked01 (d := 11) (start := 155) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_155_ok

private theorem batch11_159_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 159 4 = true := by decide +kernel

private theorem batch11_159 : Covers01 11 matrixRows11 159 163 :=
  of_checked01 (d := 11) (start := 159) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_159_ok

private theorem batch11_163_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 163 4 = true := by decide +kernel

private theorem batch11_163 : Covers01 11 matrixRows11 163 167 :=
  of_checked01 (d := 11) (start := 163) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_163_ok

private theorem batch11_167_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 167 4 = true := by decide +kernel

private theorem batch11_167 : Covers01 11 matrixRows11 167 171 :=
  of_checked01 (d := 11) (start := 167) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_167_ok

private theorem batch11_171_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 171 4 = true := by decide +kernel

private theorem batch11_171 : Covers01 11 matrixRows11 171 175 :=
  of_checked01 (d := 11) (start := 171) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_171_ok

private theorem batch11_175_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 175 4 = true := by decide +kernel

private theorem batch11_175 : Covers01 11 matrixRows11 175 179 :=
  of_checked01 (d := 11) (start := 175) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_175_ok

private theorem batch11_179_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 179 4 = true := by decide +kernel

private theorem batch11_179 : Covers01 11 matrixRows11 179 183 :=
  of_checked01 (d := 11) (start := 179) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_179_ok

private theorem batch11_183_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 183 1 = true := by decide +kernel

private theorem batch11_183 : Covers01 11 matrixRows11 183 184 :=
  of_checked01 (d := 11) (start := 183) (n := 1) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_183_ok

theorem rows11_147 : Covers01 11 matrixRows11 147 184 :=
  (join01_rows (join01_rows (join01_rows batch11_147 batch11_151) (join01_rows batch11_155 (join01_rows batch11_159 batch11_163))) (join01_rows (join01_rows batch11_167 batch11_171) (join01_rows batch11_175 (join01_rows batch11_179 batch11_183))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_147
