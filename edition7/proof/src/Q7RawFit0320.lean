import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0320

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0320at0 : fitRange 3 2 0 c0320 0 10 = true := by decide +kernel
theorem actual0320at10 : fitRange 3 2 0 c0320 10 10 = true := by decide +kernel
theorem actual0320at20 : fitRange 3 2 0 c0320 20 10 = true := by decide +kernel
theorem actual0320at30 : fitRange 3 2 0 c0320 30 10 = true := by decide +kernel
theorem actual0320at40 : fitRange 3 2 0 c0320 40 10 = true := by decide +kernel
theorem actual0320at50 : fitRange 3 2 0 c0320 50 10 = true := by decide +kernel
theorem actual0320at60 : fitRange 3 2 0 c0320 60 10 = true := by decide +kernel
theorem actual0320at70 : fitRange 3 2 0 c0320 70 10 = true := by decide +kernel
theorem actual0320at80 : fitRange 3 2 0 c0320 80 10 = true := by decide +kernel
theorem actual0320at90 : fitRange 3 2 0 c0320 90 10 = true := by decide +kernel
theorem actual0320at100 : fitRange 3 2 0 c0320 100 10 = true := by decide +kernel
theorem actual0320at110 : fitRange 3 2 0 c0320 110 10 = true := by decide +kernel
theorem actual0320at120 : fitRange 3 2 0 c0320 120 10 = true := by decide +kernel
theorem actual0320at130 : fitRange 3 2 0 c0320 130 10 = true := by decide +kernel
theorem actual0320at140 : fitRange 3 2 0 c0320 140 10 = true := by decide +kernel
theorem actual0320at150 : fitRange 3 2 0 c0320 150 10 = true := by decide +kernel
theorem actual0320at160 : fitRange 3 2 0 c0320 160 10 = true := by decide +kernel
theorem actual0320at170 : fitRange 3 2 0 c0320 170 10 = true := by decide +kernel
theorem actual0320at180 : fitRange 3 2 0 c0320 180 10 = true := by decide +kernel
theorem actual0320at190 : fitRange 3 2 0 c0320 190 10 = true := by decide +kernel
theorem actual0320at200 : fitRange 3 2 0 c0320 200 10 = true := by decide +kernel
theorem actual0320at210 : fitRange 3 2 0 c0320 210 10 = true := by decide +kernel
theorem actual0320at220 : fitRange 3 2 0 c0320 220 10 = true := by decide +kernel
theorem actual0320at230 : fitRange 3 2 0 c0320 230 10 = true := by decide +kernel
theorem actual0320at240 : fitRange 3 2 0 c0320 240 10 = true := by decide +kernel
theorem actual0320at250 : fitRange 3 2 0 c0320 250 10 = true := by decide +kernel
theorem actual0320at260 : fitRange 3 2 0 c0320 260 10 = true := by decide +kernel
theorem actual0320at270 : fitRange 3 2 0 c0320 270 10 = true := by decide +kernel
theorem actual0320at280 : fitRange 3 2 0 c0320 280 8 = true := by decide +kernel

theorem fitted0320 : Fitted 3 2 0 c0320 := by
  have h : central 3 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0320at0 (fit_append (x:=10) (y:=10) actual0320at10 actual0320at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0320at30 actual0320at40) (fit_append (x:=10) (y:=10) actual0320at50 actual0320at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0320at70 (fit_append (x:=10) (y:=10) actual0320at80 actual0320at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0320at100 actual0320at110) (fit_append (x:=10) (y:=10) actual0320at120 actual0320at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0320at140 (fit_append (x:=10) (y:=10) actual0320at150 actual0320at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0320at170 actual0320at180) (fit_append (x:=10) (y:=10) actual0320at190 actual0320at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0320at210 actual0320at220) (fit_append (x:=10) (y:=10) actual0320at230 actual0320at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0320at250 actual0320at260) (fit_append (x:=10) (y:=8) actual0320at270 actual0320at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0320
