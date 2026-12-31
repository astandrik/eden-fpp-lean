import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0203

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0203at0 : fitRange 2 0 3 c0203 0 10 = true := by decide +kernel
theorem actual0203at10 : fitRange 2 0 3 c0203 10 10 = true := by decide +kernel
theorem actual0203at20 : fitRange 2 0 3 c0203 20 10 = true := by decide +kernel
theorem actual0203at30 : fitRange 2 0 3 c0203 30 10 = true := by decide +kernel
theorem actual0203at40 : fitRange 2 0 3 c0203 40 10 = true := by decide +kernel
theorem actual0203at50 : fitRange 2 0 3 c0203 50 10 = true := by decide +kernel
theorem actual0203at60 : fitRange 2 0 3 c0203 60 10 = true := by decide +kernel
theorem actual0203at70 : fitRange 2 0 3 c0203 70 10 = true := by decide +kernel
theorem actual0203at80 : fitRange 2 0 3 c0203 80 10 = true := by decide +kernel
theorem actual0203at90 : fitRange 2 0 3 c0203 90 10 = true := by decide +kernel
theorem actual0203at100 : fitRange 2 0 3 c0203 100 10 = true := by decide +kernel
theorem actual0203at110 : fitRange 2 0 3 c0203 110 10 = true := by decide +kernel
theorem actual0203at120 : fitRange 2 0 3 c0203 120 10 = true := by decide +kernel
theorem actual0203at130 : fitRange 2 0 3 c0203 130 10 = true := by decide +kernel
theorem actual0203at140 : fitRange 2 0 3 c0203 140 10 = true := by decide +kernel
theorem actual0203at150 : fitRange 2 0 3 c0203 150 10 = true := by decide +kernel
theorem actual0203at160 : fitRange 2 0 3 c0203 160 10 = true := by decide +kernel
theorem actual0203at170 : fitRange 2 0 3 c0203 170 10 = true := by decide +kernel
theorem actual0203at180 : fitRange 2 0 3 c0203 180 10 = true := by decide +kernel
theorem actual0203at190 : fitRange 2 0 3 c0203 190 10 = true := by decide +kernel
theorem actual0203at200 : fitRange 2 0 3 c0203 200 10 = true := by decide +kernel
theorem actual0203at210 : fitRange 2 0 3 c0203 210 10 = true := by decide +kernel
theorem actual0203at220 : fitRange 2 0 3 c0203 220 10 = true := by decide +kernel
theorem actual0203at230 : fitRange 2 0 3 c0203 230 10 = true := by decide +kernel
theorem actual0203at240 : fitRange 2 0 3 c0203 240 10 = true := by decide +kernel
theorem actual0203at250 : fitRange 2 0 3 c0203 250 10 = true := by decide +kernel
theorem actual0203at260 : fitRange 2 0 3 c0203 260 10 = true := by decide +kernel
theorem actual0203at270 : fitRange 2 0 3 c0203 270 10 = true := by decide +kernel
theorem actual0203at280 : fitRange 2 0 3 c0203 280 4 = true := by decide +kernel

theorem fitted0203 : Fitted 2 0 3 c0203 := by
  have h : central 2 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0203at0 (fit_append (x:=10) (y:=10) actual0203at10 actual0203at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0203at30 actual0203at40) (fit_append (x:=10) (y:=10) actual0203at50 actual0203at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0203at70 (fit_append (x:=10) (y:=10) actual0203at80 actual0203at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0203at100 actual0203at110) (fit_append (x:=10) (y:=10) actual0203at120 actual0203at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0203at140 (fit_append (x:=10) (y:=10) actual0203at150 actual0203at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0203at170 actual0203at180) (fit_append (x:=10) (y:=10) actual0203at190 actual0203at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0203at210 actual0203at220) (fit_append (x:=10) (y:=10) actual0203at230 actual0203at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0203at250 actual0203at260) (fit_append (x:=10) (y:=4) actual0203at270 actual0203at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0203
