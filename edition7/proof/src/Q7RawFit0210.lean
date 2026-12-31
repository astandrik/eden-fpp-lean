import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0210

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0210at0 : fitRange 2 1 0 c0210 0 10 = true := by decide +kernel
theorem actual0210at10 : fitRange 2 1 0 c0210 10 10 = true := by decide +kernel
theorem actual0210at20 : fitRange 2 1 0 c0210 20 10 = true := by decide +kernel
theorem actual0210at30 : fitRange 2 1 0 c0210 30 10 = true := by decide +kernel
theorem actual0210at40 : fitRange 2 1 0 c0210 40 10 = true := by decide +kernel
theorem actual0210at50 : fitRange 2 1 0 c0210 50 10 = true := by decide +kernel
theorem actual0210at60 : fitRange 2 1 0 c0210 60 10 = true := by decide +kernel
theorem actual0210at70 : fitRange 2 1 0 c0210 70 10 = true := by decide +kernel
theorem actual0210at80 : fitRange 2 1 0 c0210 80 10 = true := by decide +kernel
theorem actual0210at90 : fitRange 2 1 0 c0210 90 10 = true := by decide +kernel
theorem actual0210at100 : fitRange 2 1 0 c0210 100 10 = true := by decide +kernel
theorem actual0210at110 : fitRange 2 1 0 c0210 110 10 = true := by decide +kernel
theorem actual0210at120 : fitRange 2 1 0 c0210 120 10 = true := by decide +kernel
theorem actual0210at130 : fitRange 2 1 0 c0210 130 10 = true := by decide +kernel
theorem actual0210at140 : fitRange 2 1 0 c0210 140 10 = true := by decide +kernel
theorem actual0210at150 : fitRange 2 1 0 c0210 150 10 = true := by decide +kernel
theorem actual0210at160 : fitRange 2 1 0 c0210 160 10 = true := by decide +kernel
theorem actual0210at170 : fitRange 2 1 0 c0210 170 10 = true := by decide +kernel
theorem actual0210at180 : fitRange 2 1 0 c0210 180 10 = true := by decide +kernel
theorem actual0210at190 : fitRange 2 1 0 c0210 190 10 = true := by decide +kernel
theorem actual0210at200 : fitRange 2 1 0 c0210 200 10 = true := by decide +kernel
theorem actual0210at210 : fitRange 2 1 0 c0210 210 10 = true := by decide +kernel
theorem actual0210at220 : fitRange 2 1 0 c0210 220 10 = true := by decide +kernel
theorem actual0210at230 : fitRange 2 1 0 c0210 230 10 = true := by decide +kernel
theorem actual0210at240 : fitRange 2 1 0 c0210 240 10 = true := by decide +kernel
theorem actual0210at250 : fitRange 2 1 0 c0210 250 10 = true := by decide +kernel
theorem actual0210at260 : fitRange 2 1 0 c0210 260 10 = true := by decide +kernel
theorem actual0210at270 : fitRange 2 1 0 c0210 270 10 = true := by decide +kernel
theorem actual0210at280 : fitRange 2 1 0 c0210 280 4 = true := by decide +kernel

theorem fitted0210 : Fitted 2 1 0 c0210 := by
  have h : central 2 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0210at0 (fit_append (x:=10) (y:=10) actual0210at10 actual0210at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0210at30 actual0210at40) (fit_append (x:=10) (y:=10) actual0210at50 actual0210at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0210at70 (fit_append (x:=10) (y:=10) actual0210at80 actual0210at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0210at100 actual0210at110) (fit_append (x:=10) (y:=10) actual0210at120 actual0210at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0210at140 (fit_append (x:=10) (y:=10) actual0210at150 actual0210at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0210at170 actual0210at180) (fit_append (x:=10) (y:=10) actual0210at190 actual0210at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0210at210 actual0210at220) (fit_append (x:=10) (y:=10) actual0210at230 actual0210at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0210at250 actual0210at260) (fit_append (x:=10) (y:=4) actual0210at270 actual0210at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0210
