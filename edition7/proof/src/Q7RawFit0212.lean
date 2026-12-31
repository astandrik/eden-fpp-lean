import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0212

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0212at0 : fitRange 2 1 2 c0212 0 10 = true := by decide +kernel
theorem actual0212at10 : fitRange 2 1 2 c0212 10 10 = true := by decide +kernel
theorem actual0212at20 : fitRange 2 1 2 c0212 20 10 = true := by decide +kernel
theorem actual0212at30 : fitRange 2 1 2 c0212 30 10 = true := by decide +kernel
theorem actual0212at40 : fitRange 2 1 2 c0212 40 10 = true := by decide +kernel
theorem actual0212at50 : fitRange 2 1 2 c0212 50 10 = true := by decide +kernel
theorem actual0212at60 : fitRange 2 1 2 c0212 60 10 = true := by decide +kernel
theorem actual0212at70 : fitRange 2 1 2 c0212 70 10 = true := by decide +kernel
theorem actual0212at80 : fitRange 2 1 2 c0212 80 10 = true := by decide +kernel
theorem actual0212at90 : fitRange 2 1 2 c0212 90 10 = true := by decide +kernel
theorem actual0212at100 : fitRange 2 1 2 c0212 100 10 = true := by decide +kernel
theorem actual0212at110 : fitRange 2 1 2 c0212 110 10 = true := by decide +kernel
theorem actual0212at120 : fitRange 2 1 2 c0212 120 10 = true := by decide +kernel
theorem actual0212at130 : fitRange 2 1 2 c0212 130 10 = true := by decide +kernel
theorem actual0212at140 : fitRange 2 1 2 c0212 140 10 = true := by decide +kernel
theorem actual0212at150 : fitRange 2 1 2 c0212 150 10 = true := by decide +kernel
theorem actual0212at160 : fitRange 2 1 2 c0212 160 10 = true := by decide +kernel
theorem actual0212at170 : fitRange 2 1 2 c0212 170 10 = true := by decide +kernel
theorem actual0212at180 : fitRange 2 1 2 c0212 180 10 = true := by decide +kernel
theorem actual0212at190 : fitRange 2 1 2 c0212 190 10 = true := by decide +kernel
theorem actual0212at200 : fitRange 2 1 2 c0212 200 10 = true := by decide +kernel
theorem actual0212at210 : fitRange 2 1 2 c0212 210 10 = true := by decide +kernel
theorem actual0212at220 : fitRange 2 1 2 c0212 220 10 = true := by decide +kernel
theorem actual0212at230 : fitRange 2 1 2 c0212 230 10 = true := by decide +kernel
theorem actual0212at240 : fitRange 2 1 2 c0212 240 10 = true := by decide +kernel
theorem actual0212at250 : fitRange 2 1 2 c0212 250 10 = true := by decide +kernel
theorem actual0212at260 : fitRange 2 1 2 c0212 260 10 = true := by decide +kernel
theorem actual0212at270 : fitRange 2 1 2 c0212 270 10 = true := by decide +kernel
theorem actual0212at280 : fitRange 2 1 2 c0212 280 4 = true := by decide +kernel

theorem fitted0212 : Fitted 2 1 2 c0212 := by
  have h : central 2 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0212at0 (fit_append (x:=10) (y:=10) actual0212at10 actual0212at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0212at30 actual0212at40) (fit_append (x:=10) (y:=10) actual0212at50 actual0212at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0212at70 (fit_append (x:=10) (y:=10) actual0212at80 actual0212at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0212at100 actual0212at110) (fit_append (x:=10) (y:=10) actual0212at120 actual0212at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0212at140 (fit_append (x:=10) (y:=10) actual0212at150 actual0212at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0212at170 actual0212at180) (fit_append (x:=10) (y:=10) actual0212at190 actual0212at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0212at210 actual0212at220) (fit_append (x:=10) (y:=10) actual0212at230 actual0212at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0212at250 actual0212at260) (fit_append (x:=10) (y:=4) actual0212at270 actual0212at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0212
