import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0332

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0332at0 : fitRange 3 3 2 c0332 0 10 = true := by decide +kernel
theorem actual0332at10 : fitRange 3 3 2 c0332 10 10 = true := by decide +kernel
theorem actual0332at20 : fitRange 3 3 2 c0332 20 10 = true := by decide +kernel
theorem actual0332at30 : fitRange 3 3 2 c0332 30 10 = true := by decide +kernel
theorem actual0332at40 : fitRange 3 3 2 c0332 40 10 = true := by decide +kernel
theorem actual0332at50 : fitRange 3 3 2 c0332 50 10 = true := by decide +kernel
theorem actual0332at60 : fitRange 3 3 2 c0332 60 10 = true := by decide +kernel
theorem actual0332at70 : fitRange 3 3 2 c0332 70 10 = true := by decide +kernel
theorem actual0332at80 : fitRange 3 3 2 c0332 80 10 = true := by decide +kernel
theorem actual0332at90 : fitRange 3 3 2 c0332 90 10 = true := by decide +kernel
theorem actual0332at100 : fitRange 3 3 2 c0332 100 10 = true := by decide +kernel
theorem actual0332at110 : fitRange 3 3 2 c0332 110 10 = true := by decide +kernel
theorem actual0332at120 : fitRange 3 3 2 c0332 120 10 = true := by decide +kernel
theorem actual0332at130 : fitRange 3 3 2 c0332 130 10 = true := by decide +kernel
theorem actual0332at140 : fitRange 3 3 2 c0332 140 10 = true := by decide +kernel
theorem actual0332at150 : fitRange 3 3 2 c0332 150 10 = true := by decide +kernel
theorem actual0332at160 : fitRange 3 3 2 c0332 160 10 = true := by decide +kernel
theorem actual0332at170 : fitRange 3 3 2 c0332 170 10 = true := by decide +kernel
theorem actual0332at180 : fitRange 3 3 2 c0332 180 10 = true := by decide +kernel
theorem actual0332at190 : fitRange 3 3 2 c0332 190 10 = true := by decide +kernel
theorem actual0332at200 : fitRange 3 3 2 c0332 200 10 = true := by decide +kernel
theorem actual0332at210 : fitRange 3 3 2 c0332 210 10 = true := by decide +kernel
theorem actual0332at220 : fitRange 3 3 2 c0332 220 10 = true := by decide +kernel
theorem actual0332at230 : fitRange 3 3 2 c0332 230 10 = true := by decide +kernel
theorem actual0332at240 : fitRange 3 3 2 c0332 240 10 = true := by decide +kernel
theorem actual0332at250 : fitRange 3 3 2 c0332 250 10 = true := by decide +kernel
theorem actual0332at260 : fitRange 3 3 2 c0332 260 10 = true := by decide +kernel
theorem actual0332at270 : fitRange 3 3 2 c0332 270 10 = true := by decide +kernel
theorem actual0332at280 : fitRange 3 3 2 c0332 280 8 = true := by decide +kernel

theorem fitted0332 : Fitted 3 3 2 c0332 := by
  have h : central 3 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0332at0 (fit_append (x:=10) (y:=10) actual0332at10 actual0332at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0332at30 actual0332at40) (fit_append (x:=10) (y:=10) actual0332at50 actual0332at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0332at70 (fit_append (x:=10) (y:=10) actual0332at80 actual0332at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0332at100 actual0332at110) (fit_append (x:=10) (y:=10) actual0332at120 actual0332at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0332at140 (fit_append (x:=10) (y:=10) actual0332at150 actual0332at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0332at170 actual0332at180) (fit_append (x:=10) (y:=10) actual0332at190 actual0332at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0332at210 actual0332at220) (fit_append (x:=10) (y:=10) actual0332at230 actual0332at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0332at250 actual0332at260) (fit_append (x:=10) (y:=8) actual0332at270 actual0332at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0332
