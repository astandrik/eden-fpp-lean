import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0401

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0401at0 : fitRange 4 0 1 c0401 0 10 = true := by decide +kernel
theorem actual0401at10 : fitRange 4 0 1 c0401 10 10 = true := by decide +kernel
theorem actual0401at20 : fitRange 4 0 1 c0401 20 10 = true := by decide +kernel
theorem actual0401at30 : fitRange 4 0 1 c0401 30 10 = true := by decide +kernel
theorem actual0401at40 : fitRange 4 0 1 c0401 40 10 = true := by decide +kernel
theorem actual0401at50 : fitRange 4 0 1 c0401 50 10 = true := by decide +kernel
theorem actual0401at60 : fitRange 4 0 1 c0401 60 10 = true := by decide +kernel
theorem actual0401at70 : fitRange 4 0 1 c0401 70 10 = true := by decide +kernel
theorem actual0401at80 : fitRange 4 0 1 c0401 80 10 = true := by decide +kernel
theorem actual0401at90 : fitRange 4 0 1 c0401 90 10 = true := by decide +kernel
theorem actual0401at100 : fitRange 4 0 1 c0401 100 10 = true := by decide +kernel
theorem actual0401at110 : fitRange 4 0 1 c0401 110 10 = true := by decide +kernel
theorem actual0401at120 : fitRange 4 0 1 c0401 120 10 = true := by decide +kernel
theorem actual0401at130 : fitRange 4 0 1 c0401 130 10 = true := by decide +kernel
theorem actual0401at140 : fitRange 4 0 1 c0401 140 10 = true := by decide +kernel
theorem actual0401at150 : fitRange 4 0 1 c0401 150 10 = true := by decide +kernel
theorem actual0401at160 : fitRange 4 0 1 c0401 160 10 = true := by decide +kernel
theorem actual0401at170 : fitRange 4 0 1 c0401 170 10 = true := by decide +kernel
theorem actual0401at180 : fitRange 4 0 1 c0401 180 10 = true := by decide +kernel
theorem actual0401at190 : fitRange 4 0 1 c0401 190 10 = true := by decide +kernel
theorem actual0401at200 : fitRange 4 0 1 c0401 200 10 = true := by decide +kernel
theorem actual0401at210 : fitRange 4 0 1 c0401 210 10 = true := by decide +kernel
theorem actual0401at220 : fitRange 4 0 1 c0401 220 10 = true := by decide +kernel
theorem actual0401at230 : fitRange 4 0 1 c0401 230 10 = true := by decide +kernel
theorem actual0401at240 : fitRange 4 0 1 c0401 240 10 = true := by decide +kernel
theorem actual0401at250 : fitRange 4 0 1 c0401 250 10 = true := by decide +kernel
theorem actual0401at260 : fitRange 4 0 1 c0401 260 10 = true := by decide +kernel
theorem actual0401at270 : fitRange 4 0 1 c0401 270 10 = true := by decide +kernel
theorem actual0401at280 : fitRange 4 0 1 c0401 280 10 = true := by decide +kernel
theorem actual0401at290 : fitRange 4 0 1 c0401 290 2 = true := by decide +kernel

theorem fitted0401 : Fitted 4 0 1 c0401 := by
  have h : central 4 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0401at0 (fit_append (x:=10) (y:=10) actual0401at10 actual0401at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0401at30 actual0401at40) (fit_append (x:=10) (y:=10) actual0401at50 actual0401at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0401at70 actual0401at80) (fit_append (x:=10) (y:=10) actual0401at90 actual0401at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0401at110 actual0401at120) (fit_append (x:=10) (y:=10) actual0401at130 actual0401at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0401at150 (fit_append (x:=10) (y:=10) actual0401at160 actual0401at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0401at180 actual0401at190) (fit_append (x:=10) (y:=10) actual0401at200 actual0401at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0401at220 actual0401at230) (fit_append (x:=10) (y:=10) actual0401at240 actual0401at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0401at260 actual0401at270) (fit_append (x:=10) (y:=2) actual0401at280 actual0401at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0401
