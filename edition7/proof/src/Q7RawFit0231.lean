import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0231

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0231at0 : fitRange 2 3 1 c0231 0 10 = true := by decide +kernel
theorem actual0231at10 : fitRange 2 3 1 c0231 10 10 = true := by decide +kernel
theorem actual0231at20 : fitRange 2 3 1 c0231 20 10 = true := by decide +kernel
theorem actual0231at30 : fitRange 2 3 1 c0231 30 10 = true := by decide +kernel
theorem actual0231at40 : fitRange 2 3 1 c0231 40 10 = true := by decide +kernel
theorem actual0231at50 : fitRange 2 3 1 c0231 50 10 = true := by decide +kernel
theorem actual0231at60 : fitRange 2 3 1 c0231 60 10 = true := by decide +kernel
theorem actual0231at70 : fitRange 2 3 1 c0231 70 10 = true := by decide +kernel
theorem actual0231at80 : fitRange 2 3 1 c0231 80 10 = true := by decide +kernel
theorem actual0231at90 : fitRange 2 3 1 c0231 90 10 = true := by decide +kernel
theorem actual0231at100 : fitRange 2 3 1 c0231 100 10 = true := by decide +kernel
theorem actual0231at110 : fitRange 2 3 1 c0231 110 10 = true := by decide +kernel
theorem actual0231at120 : fitRange 2 3 1 c0231 120 10 = true := by decide +kernel
theorem actual0231at130 : fitRange 2 3 1 c0231 130 10 = true := by decide +kernel
theorem actual0231at140 : fitRange 2 3 1 c0231 140 10 = true := by decide +kernel
theorem actual0231at150 : fitRange 2 3 1 c0231 150 10 = true := by decide +kernel
theorem actual0231at160 : fitRange 2 3 1 c0231 160 10 = true := by decide +kernel
theorem actual0231at170 : fitRange 2 3 1 c0231 170 10 = true := by decide +kernel
theorem actual0231at180 : fitRange 2 3 1 c0231 180 10 = true := by decide +kernel
theorem actual0231at190 : fitRange 2 3 1 c0231 190 10 = true := by decide +kernel
theorem actual0231at200 : fitRange 2 3 1 c0231 200 10 = true := by decide +kernel
theorem actual0231at210 : fitRange 2 3 1 c0231 210 10 = true := by decide +kernel
theorem actual0231at220 : fitRange 2 3 1 c0231 220 10 = true := by decide +kernel
theorem actual0231at230 : fitRange 2 3 1 c0231 230 10 = true := by decide +kernel
theorem actual0231at240 : fitRange 2 3 1 c0231 240 10 = true := by decide +kernel
theorem actual0231at250 : fitRange 2 3 1 c0231 250 10 = true := by decide +kernel
theorem actual0231at260 : fitRange 2 3 1 c0231 260 10 = true := by decide +kernel
theorem actual0231at270 : fitRange 2 3 1 c0231 270 10 = true := by decide +kernel
theorem actual0231at280 : fitRange 2 3 1 c0231 280 4 = true := by decide +kernel

theorem fitted0231 : Fitted 2 3 1 c0231 := by
  have h : central 2 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0231at0 (fit_append (x:=10) (y:=10) actual0231at10 actual0231at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0231at30 actual0231at40) (fit_append (x:=10) (y:=10) actual0231at50 actual0231at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0231at70 (fit_append (x:=10) (y:=10) actual0231at80 actual0231at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0231at100 actual0231at110) (fit_append (x:=10) (y:=10) actual0231at120 actual0231at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0231at140 (fit_append (x:=10) (y:=10) actual0231at150 actual0231at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0231at170 actual0231at180) (fit_append (x:=10) (y:=10) actual0231at190 actual0231at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0231at210 actual0231at220) (fit_append (x:=10) (y:=10) actual0231at230 actual0231at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0231at250 actual0231at260) (fit_append (x:=10) (y:=4) actual0231at270 actual0231at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0231
