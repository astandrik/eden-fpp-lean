import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0222

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0222at0 : fitRange 2 2 2 c0222 0 10 = true := by decide +kernel
theorem actual0222at10 : fitRange 2 2 2 c0222 10 10 = true := by decide +kernel
theorem actual0222at20 : fitRange 2 2 2 c0222 20 10 = true := by decide +kernel
theorem actual0222at30 : fitRange 2 2 2 c0222 30 10 = true := by decide +kernel
theorem actual0222at40 : fitRange 2 2 2 c0222 40 10 = true := by decide +kernel
theorem actual0222at50 : fitRange 2 2 2 c0222 50 10 = true := by decide +kernel
theorem actual0222at60 : fitRange 2 2 2 c0222 60 10 = true := by decide +kernel
theorem actual0222at70 : fitRange 2 2 2 c0222 70 10 = true := by decide +kernel
theorem actual0222at80 : fitRange 2 2 2 c0222 80 10 = true := by decide +kernel
theorem actual0222at90 : fitRange 2 2 2 c0222 90 10 = true := by decide +kernel
theorem actual0222at100 : fitRange 2 2 2 c0222 100 10 = true := by decide +kernel
theorem actual0222at110 : fitRange 2 2 2 c0222 110 10 = true := by decide +kernel
theorem actual0222at120 : fitRange 2 2 2 c0222 120 10 = true := by decide +kernel
theorem actual0222at130 : fitRange 2 2 2 c0222 130 10 = true := by decide +kernel
theorem actual0222at140 : fitRange 2 2 2 c0222 140 10 = true := by decide +kernel
theorem actual0222at150 : fitRange 2 2 2 c0222 150 10 = true := by decide +kernel
theorem actual0222at160 : fitRange 2 2 2 c0222 160 10 = true := by decide +kernel
theorem actual0222at170 : fitRange 2 2 2 c0222 170 10 = true := by decide +kernel
theorem actual0222at180 : fitRange 2 2 2 c0222 180 10 = true := by decide +kernel
theorem actual0222at190 : fitRange 2 2 2 c0222 190 10 = true := by decide +kernel
theorem actual0222at200 : fitRange 2 2 2 c0222 200 10 = true := by decide +kernel
theorem actual0222at210 : fitRange 2 2 2 c0222 210 10 = true := by decide +kernel
theorem actual0222at220 : fitRange 2 2 2 c0222 220 10 = true := by decide +kernel
theorem actual0222at230 : fitRange 2 2 2 c0222 230 10 = true := by decide +kernel
theorem actual0222at240 : fitRange 2 2 2 c0222 240 10 = true := by decide +kernel
theorem actual0222at250 : fitRange 2 2 2 c0222 250 10 = true := by decide +kernel
theorem actual0222at260 : fitRange 2 2 2 c0222 260 10 = true := by decide +kernel
theorem actual0222at270 : fitRange 2 2 2 c0222 270 10 = true := by decide +kernel
theorem actual0222at280 : fitRange 2 2 2 c0222 280 4 = true := by decide +kernel

theorem fitted0222 : Fitted 2 2 2 c0222 := by
  have h : central 2 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0222at0 (fit_append (x:=10) (y:=10) actual0222at10 actual0222at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0222at30 actual0222at40) (fit_append (x:=10) (y:=10) actual0222at50 actual0222at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0222at70 (fit_append (x:=10) (y:=10) actual0222at80 actual0222at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0222at100 actual0222at110) (fit_append (x:=10) (y:=10) actual0222at120 actual0222at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0222at140 (fit_append (x:=10) (y:=10) actual0222at150 actual0222at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0222at170 actual0222at180) (fit_append (x:=10) (y:=10) actual0222at190 actual0222at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0222at210 actual0222at220) (fit_append (x:=10) (y:=10) actual0222at230 actual0222at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0222at250 actual0222at260) (fit_append (x:=10) (y:=4) actual0222at270 actual0222at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0222
