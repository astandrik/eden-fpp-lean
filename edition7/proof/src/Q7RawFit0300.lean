import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0300

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0300at0 : fitRange 3 0 0 c0300 0 10 = true := by decide +kernel
theorem actual0300at10 : fitRange 3 0 0 c0300 10 10 = true := by decide +kernel
theorem actual0300at20 : fitRange 3 0 0 c0300 20 10 = true := by decide +kernel
theorem actual0300at30 : fitRange 3 0 0 c0300 30 10 = true := by decide +kernel
theorem actual0300at40 : fitRange 3 0 0 c0300 40 10 = true := by decide +kernel
theorem actual0300at50 : fitRange 3 0 0 c0300 50 10 = true := by decide +kernel
theorem actual0300at60 : fitRange 3 0 0 c0300 60 10 = true := by decide +kernel
theorem actual0300at70 : fitRange 3 0 0 c0300 70 10 = true := by decide +kernel
theorem actual0300at80 : fitRange 3 0 0 c0300 80 10 = true := by decide +kernel
theorem actual0300at90 : fitRange 3 0 0 c0300 90 10 = true := by decide +kernel
theorem actual0300at100 : fitRange 3 0 0 c0300 100 10 = true := by decide +kernel
theorem actual0300at110 : fitRange 3 0 0 c0300 110 10 = true := by decide +kernel
theorem actual0300at120 : fitRange 3 0 0 c0300 120 10 = true := by decide +kernel
theorem actual0300at130 : fitRange 3 0 0 c0300 130 10 = true := by decide +kernel
theorem actual0300at140 : fitRange 3 0 0 c0300 140 10 = true := by decide +kernel
theorem actual0300at150 : fitRange 3 0 0 c0300 150 10 = true := by decide +kernel
theorem actual0300at160 : fitRange 3 0 0 c0300 160 10 = true := by decide +kernel
theorem actual0300at170 : fitRange 3 0 0 c0300 170 10 = true := by decide +kernel
theorem actual0300at180 : fitRange 3 0 0 c0300 180 10 = true := by decide +kernel
theorem actual0300at190 : fitRange 3 0 0 c0300 190 10 = true := by decide +kernel
theorem actual0300at200 : fitRange 3 0 0 c0300 200 10 = true := by decide +kernel
theorem actual0300at210 : fitRange 3 0 0 c0300 210 10 = true := by decide +kernel
theorem actual0300at220 : fitRange 3 0 0 c0300 220 10 = true := by decide +kernel
theorem actual0300at230 : fitRange 3 0 0 c0300 230 10 = true := by decide +kernel
theorem actual0300at240 : fitRange 3 0 0 c0300 240 10 = true := by decide +kernel
theorem actual0300at250 : fitRange 3 0 0 c0300 250 10 = true := by decide +kernel
theorem actual0300at260 : fitRange 3 0 0 c0300 260 10 = true := by decide +kernel
theorem actual0300at270 : fitRange 3 0 0 c0300 270 10 = true := by decide +kernel
theorem actual0300at280 : fitRange 3 0 0 c0300 280 8 = true := by decide +kernel

theorem fitted0300 : Fitted 3 0 0 c0300 := by
  have h : central 3 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0300at0 (fit_append (x:=10) (y:=10) actual0300at10 actual0300at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0300at30 actual0300at40) (fit_append (x:=10) (y:=10) actual0300at50 actual0300at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0300at70 (fit_append (x:=10) (y:=10) actual0300at80 actual0300at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0300at100 actual0300at110) (fit_append (x:=10) (y:=10) actual0300at120 actual0300at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0300at140 (fit_append (x:=10) (y:=10) actual0300at150 actual0300at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0300at170 actual0300at180) (fit_append (x:=10) (y:=10) actual0300at190 actual0300at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0300at210 actual0300at220) (fit_append (x:=10) (y:=10) actual0300at230 actual0300at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0300at250 actual0300at260) (fit_append (x:=10) (y:=8) actual0300at270 actual0300at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0300
