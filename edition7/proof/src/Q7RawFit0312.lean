import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0312

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0312at0 : fitRange 3 1 2 c0312 0 10 = true := by decide +kernel
theorem actual0312at10 : fitRange 3 1 2 c0312 10 10 = true := by decide +kernel
theorem actual0312at20 : fitRange 3 1 2 c0312 20 10 = true := by decide +kernel
theorem actual0312at30 : fitRange 3 1 2 c0312 30 10 = true := by decide +kernel
theorem actual0312at40 : fitRange 3 1 2 c0312 40 10 = true := by decide +kernel
theorem actual0312at50 : fitRange 3 1 2 c0312 50 10 = true := by decide +kernel
theorem actual0312at60 : fitRange 3 1 2 c0312 60 10 = true := by decide +kernel
theorem actual0312at70 : fitRange 3 1 2 c0312 70 10 = true := by decide +kernel
theorem actual0312at80 : fitRange 3 1 2 c0312 80 10 = true := by decide +kernel
theorem actual0312at90 : fitRange 3 1 2 c0312 90 10 = true := by decide +kernel
theorem actual0312at100 : fitRange 3 1 2 c0312 100 10 = true := by decide +kernel
theorem actual0312at110 : fitRange 3 1 2 c0312 110 10 = true := by decide +kernel
theorem actual0312at120 : fitRange 3 1 2 c0312 120 10 = true := by decide +kernel
theorem actual0312at130 : fitRange 3 1 2 c0312 130 10 = true := by decide +kernel
theorem actual0312at140 : fitRange 3 1 2 c0312 140 10 = true := by decide +kernel
theorem actual0312at150 : fitRange 3 1 2 c0312 150 10 = true := by decide +kernel
theorem actual0312at160 : fitRange 3 1 2 c0312 160 10 = true := by decide +kernel
theorem actual0312at170 : fitRange 3 1 2 c0312 170 10 = true := by decide +kernel
theorem actual0312at180 : fitRange 3 1 2 c0312 180 10 = true := by decide +kernel
theorem actual0312at190 : fitRange 3 1 2 c0312 190 10 = true := by decide +kernel
theorem actual0312at200 : fitRange 3 1 2 c0312 200 10 = true := by decide +kernel
theorem actual0312at210 : fitRange 3 1 2 c0312 210 10 = true := by decide +kernel
theorem actual0312at220 : fitRange 3 1 2 c0312 220 10 = true := by decide +kernel
theorem actual0312at230 : fitRange 3 1 2 c0312 230 10 = true := by decide +kernel
theorem actual0312at240 : fitRange 3 1 2 c0312 240 10 = true := by decide +kernel
theorem actual0312at250 : fitRange 3 1 2 c0312 250 10 = true := by decide +kernel
theorem actual0312at260 : fitRange 3 1 2 c0312 260 10 = true := by decide +kernel
theorem actual0312at270 : fitRange 3 1 2 c0312 270 10 = true := by decide +kernel
theorem actual0312at280 : fitRange 3 1 2 c0312 280 8 = true := by decide +kernel

theorem fitted0312 : Fitted 3 1 2 c0312 := by
  have h : central 3 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0312at0 (fit_append (x:=10) (y:=10) actual0312at10 actual0312at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0312at30 actual0312at40) (fit_append (x:=10) (y:=10) actual0312at50 actual0312at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0312at70 (fit_append (x:=10) (y:=10) actual0312at80 actual0312at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0312at100 actual0312at110) (fit_append (x:=10) (y:=10) actual0312at120 actual0312at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0312at140 (fit_append (x:=10) (y:=10) actual0312at150 actual0312at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0312at170 actual0312at180) (fit_append (x:=10) (y:=10) actual0312at190 actual0312at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0312at210 actual0312at220) (fit_append (x:=10) (y:=10) actual0312at230 actual0312at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0312at250 actual0312at260) (fit_append (x:=10) (y:=8) actual0312at270 actual0312at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0312
