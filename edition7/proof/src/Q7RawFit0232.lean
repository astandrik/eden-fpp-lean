import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0232

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0232at0 : fitRange 2 3 2 c0232 0 10 = true := by decide +kernel
theorem actual0232at10 : fitRange 2 3 2 c0232 10 10 = true := by decide +kernel
theorem actual0232at20 : fitRange 2 3 2 c0232 20 10 = true := by decide +kernel
theorem actual0232at30 : fitRange 2 3 2 c0232 30 10 = true := by decide +kernel
theorem actual0232at40 : fitRange 2 3 2 c0232 40 10 = true := by decide +kernel
theorem actual0232at50 : fitRange 2 3 2 c0232 50 10 = true := by decide +kernel
theorem actual0232at60 : fitRange 2 3 2 c0232 60 10 = true := by decide +kernel
theorem actual0232at70 : fitRange 2 3 2 c0232 70 10 = true := by decide +kernel
theorem actual0232at80 : fitRange 2 3 2 c0232 80 10 = true := by decide +kernel
theorem actual0232at90 : fitRange 2 3 2 c0232 90 10 = true := by decide +kernel
theorem actual0232at100 : fitRange 2 3 2 c0232 100 10 = true := by decide +kernel
theorem actual0232at110 : fitRange 2 3 2 c0232 110 10 = true := by decide +kernel
theorem actual0232at120 : fitRange 2 3 2 c0232 120 10 = true := by decide +kernel
theorem actual0232at130 : fitRange 2 3 2 c0232 130 10 = true := by decide +kernel
theorem actual0232at140 : fitRange 2 3 2 c0232 140 10 = true := by decide +kernel
theorem actual0232at150 : fitRange 2 3 2 c0232 150 10 = true := by decide +kernel
theorem actual0232at160 : fitRange 2 3 2 c0232 160 10 = true := by decide +kernel
theorem actual0232at170 : fitRange 2 3 2 c0232 170 10 = true := by decide +kernel
theorem actual0232at180 : fitRange 2 3 2 c0232 180 10 = true := by decide +kernel
theorem actual0232at190 : fitRange 2 3 2 c0232 190 10 = true := by decide +kernel
theorem actual0232at200 : fitRange 2 3 2 c0232 200 10 = true := by decide +kernel
theorem actual0232at210 : fitRange 2 3 2 c0232 210 10 = true := by decide +kernel
theorem actual0232at220 : fitRange 2 3 2 c0232 220 10 = true := by decide +kernel
theorem actual0232at230 : fitRange 2 3 2 c0232 230 10 = true := by decide +kernel
theorem actual0232at240 : fitRange 2 3 2 c0232 240 10 = true := by decide +kernel
theorem actual0232at250 : fitRange 2 3 2 c0232 250 10 = true := by decide +kernel
theorem actual0232at260 : fitRange 2 3 2 c0232 260 10 = true := by decide +kernel
theorem actual0232at270 : fitRange 2 3 2 c0232 270 10 = true := by decide +kernel
theorem actual0232at280 : fitRange 2 3 2 c0232 280 4 = true := by decide +kernel

theorem fitted0232 : Fitted 2 3 2 c0232 := by
  have h : central 2 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0232at0 (fit_append (x:=10) (y:=10) actual0232at10 actual0232at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0232at30 actual0232at40) (fit_append (x:=10) (y:=10) actual0232at50 actual0232at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0232at70 (fit_append (x:=10) (y:=10) actual0232at80 actual0232at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0232at100 actual0232at110) (fit_append (x:=10) (y:=10) actual0232at120 actual0232at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0232at140 (fit_append (x:=10) (y:=10) actual0232at150 actual0232at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0232at170 actual0232at180) (fit_append (x:=10) (y:=10) actual0232at190 actual0232at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0232at210 actual0232at220) (fit_append (x:=10) (y:=10) actual0232at230 actual0232at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0232at250 actual0232at260) (fit_append (x:=10) (y:=4) actual0232at270 actual0232at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0232
