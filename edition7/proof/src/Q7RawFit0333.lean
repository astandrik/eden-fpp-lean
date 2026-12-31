import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0333

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0333at0 : fitRange 3 3 3 c0333 0 10 = true := by decide +kernel
theorem actual0333at10 : fitRange 3 3 3 c0333 10 10 = true := by decide +kernel
theorem actual0333at20 : fitRange 3 3 3 c0333 20 10 = true := by decide +kernel
theorem actual0333at30 : fitRange 3 3 3 c0333 30 10 = true := by decide +kernel
theorem actual0333at40 : fitRange 3 3 3 c0333 40 10 = true := by decide +kernel
theorem actual0333at50 : fitRange 3 3 3 c0333 50 10 = true := by decide +kernel
theorem actual0333at60 : fitRange 3 3 3 c0333 60 10 = true := by decide +kernel
theorem actual0333at70 : fitRange 3 3 3 c0333 70 10 = true := by decide +kernel
theorem actual0333at80 : fitRange 3 3 3 c0333 80 10 = true := by decide +kernel
theorem actual0333at90 : fitRange 3 3 3 c0333 90 10 = true := by decide +kernel
theorem actual0333at100 : fitRange 3 3 3 c0333 100 10 = true := by decide +kernel
theorem actual0333at110 : fitRange 3 3 3 c0333 110 10 = true := by decide +kernel
theorem actual0333at120 : fitRange 3 3 3 c0333 120 10 = true := by decide +kernel
theorem actual0333at130 : fitRange 3 3 3 c0333 130 10 = true := by decide +kernel
theorem actual0333at140 : fitRange 3 3 3 c0333 140 10 = true := by decide +kernel
theorem actual0333at150 : fitRange 3 3 3 c0333 150 10 = true := by decide +kernel
theorem actual0333at160 : fitRange 3 3 3 c0333 160 10 = true := by decide +kernel
theorem actual0333at170 : fitRange 3 3 3 c0333 170 10 = true := by decide +kernel
theorem actual0333at180 : fitRange 3 3 3 c0333 180 10 = true := by decide +kernel
theorem actual0333at190 : fitRange 3 3 3 c0333 190 10 = true := by decide +kernel
theorem actual0333at200 : fitRange 3 3 3 c0333 200 10 = true := by decide +kernel
theorem actual0333at210 : fitRange 3 3 3 c0333 210 10 = true := by decide +kernel
theorem actual0333at220 : fitRange 3 3 3 c0333 220 10 = true := by decide +kernel
theorem actual0333at230 : fitRange 3 3 3 c0333 230 10 = true := by decide +kernel
theorem actual0333at240 : fitRange 3 3 3 c0333 240 10 = true := by decide +kernel
theorem actual0333at250 : fitRange 3 3 3 c0333 250 10 = true := by decide +kernel
theorem actual0333at260 : fitRange 3 3 3 c0333 260 10 = true := by decide +kernel
theorem actual0333at270 : fitRange 3 3 3 c0333 270 10 = true := by decide +kernel
theorem actual0333at280 : fitRange 3 3 3 c0333 280 8 = true := by decide +kernel

theorem fitted0333 : Fitted 3 3 3 c0333 := by
  have h : central 3 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0333at0 (fit_append (x:=10) (y:=10) actual0333at10 actual0333at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0333at30 actual0333at40) (fit_append (x:=10) (y:=10) actual0333at50 actual0333at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0333at70 (fit_append (x:=10) (y:=10) actual0333at80 actual0333at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0333at100 actual0333at110) (fit_append (x:=10) (y:=10) actual0333at120 actual0333at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0333at140 (fit_append (x:=10) (y:=10) actual0333at150 actual0333at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0333at170 actual0333at180) (fit_append (x:=10) (y:=10) actual0333at190 actual0333at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0333at210 actual0333at220) (fit_append (x:=10) (y:=10) actual0333at230 actual0333at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0333at250 actual0333at260) (fit_append (x:=10) (y:=8) actual0333at270 actual0333at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0333
