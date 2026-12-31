import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0202

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0202at0 : fitRange 2 0 2 c0202 0 10 = true := by decide +kernel
theorem actual0202at10 : fitRange 2 0 2 c0202 10 10 = true := by decide +kernel
theorem actual0202at20 : fitRange 2 0 2 c0202 20 10 = true := by decide +kernel
theorem actual0202at30 : fitRange 2 0 2 c0202 30 10 = true := by decide +kernel
theorem actual0202at40 : fitRange 2 0 2 c0202 40 10 = true := by decide +kernel
theorem actual0202at50 : fitRange 2 0 2 c0202 50 10 = true := by decide +kernel
theorem actual0202at60 : fitRange 2 0 2 c0202 60 10 = true := by decide +kernel
theorem actual0202at70 : fitRange 2 0 2 c0202 70 10 = true := by decide +kernel
theorem actual0202at80 : fitRange 2 0 2 c0202 80 10 = true := by decide +kernel
theorem actual0202at90 : fitRange 2 0 2 c0202 90 10 = true := by decide +kernel
theorem actual0202at100 : fitRange 2 0 2 c0202 100 10 = true := by decide +kernel
theorem actual0202at110 : fitRange 2 0 2 c0202 110 10 = true := by decide +kernel
theorem actual0202at120 : fitRange 2 0 2 c0202 120 10 = true := by decide +kernel
theorem actual0202at130 : fitRange 2 0 2 c0202 130 10 = true := by decide +kernel
theorem actual0202at140 : fitRange 2 0 2 c0202 140 10 = true := by decide +kernel
theorem actual0202at150 : fitRange 2 0 2 c0202 150 10 = true := by decide +kernel
theorem actual0202at160 : fitRange 2 0 2 c0202 160 10 = true := by decide +kernel
theorem actual0202at170 : fitRange 2 0 2 c0202 170 10 = true := by decide +kernel
theorem actual0202at180 : fitRange 2 0 2 c0202 180 10 = true := by decide +kernel
theorem actual0202at190 : fitRange 2 0 2 c0202 190 10 = true := by decide +kernel
theorem actual0202at200 : fitRange 2 0 2 c0202 200 10 = true := by decide +kernel
theorem actual0202at210 : fitRange 2 0 2 c0202 210 10 = true := by decide +kernel
theorem actual0202at220 : fitRange 2 0 2 c0202 220 10 = true := by decide +kernel
theorem actual0202at230 : fitRange 2 0 2 c0202 230 10 = true := by decide +kernel
theorem actual0202at240 : fitRange 2 0 2 c0202 240 10 = true := by decide +kernel
theorem actual0202at250 : fitRange 2 0 2 c0202 250 10 = true := by decide +kernel
theorem actual0202at260 : fitRange 2 0 2 c0202 260 10 = true := by decide +kernel
theorem actual0202at270 : fitRange 2 0 2 c0202 270 10 = true := by decide +kernel
theorem actual0202at280 : fitRange 2 0 2 c0202 280 4 = true := by decide +kernel

theorem fitted0202 : Fitted 2 0 2 c0202 := by
  have h : central 2 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0202at0 (fit_append (x:=10) (y:=10) actual0202at10 actual0202at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0202at30 actual0202at40) (fit_append (x:=10) (y:=10) actual0202at50 actual0202at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0202at70 (fit_append (x:=10) (y:=10) actual0202at80 actual0202at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0202at100 actual0202at110) (fit_append (x:=10) (y:=10) actual0202at120 actual0202at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0202at140 (fit_append (x:=10) (y:=10) actual0202at150 actual0202at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0202at170 actual0202at180) (fit_append (x:=10) (y:=10) actual0202at190 actual0202at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0202at210 actual0202at220) (fit_append (x:=10) (y:=10) actual0202at230 actual0202at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0202at250 actual0202at260) (fit_append (x:=10) (y:=4) actual0202at270 actual0202at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0202
