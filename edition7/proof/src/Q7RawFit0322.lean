import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0322

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0322at0 : fitRange 3 2 2 c0322 0 10 = true := by decide +kernel
theorem actual0322at10 : fitRange 3 2 2 c0322 10 10 = true := by decide +kernel
theorem actual0322at20 : fitRange 3 2 2 c0322 20 10 = true := by decide +kernel
theorem actual0322at30 : fitRange 3 2 2 c0322 30 10 = true := by decide +kernel
theorem actual0322at40 : fitRange 3 2 2 c0322 40 10 = true := by decide +kernel
theorem actual0322at50 : fitRange 3 2 2 c0322 50 10 = true := by decide +kernel
theorem actual0322at60 : fitRange 3 2 2 c0322 60 10 = true := by decide +kernel
theorem actual0322at70 : fitRange 3 2 2 c0322 70 10 = true := by decide +kernel
theorem actual0322at80 : fitRange 3 2 2 c0322 80 10 = true := by decide +kernel
theorem actual0322at90 : fitRange 3 2 2 c0322 90 10 = true := by decide +kernel
theorem actual0322at100 : fitRange 3 2 2 c0322 100 10 = true := by decide +kernel
theorem actual0322at110 : fitRange 3 2 2 c0322 110 10 = true := by decide +kernel
theorem actual0322at120 : fitRange 3 2 2 c0322 120 10 = true := by decide +kernel
theorem actual0322at130 : fitRange 3 2 2 c0322 130 10 = true := by decide +kernel
theorem actual0322at140 : fitRange 3 2 2 c0322 140 10 = true := by decide +kernel
theorem actual0322at150 : fitRange 3 2 2 c0322 150 10 = true := by decide +kernel
theorem actual0322at160 : fitRange 3 2 2 c0322 160 10 = true := by decide +kernel
theorem actual0322at170 : fitRange 3 2 2 c0322 170 10 = true := by decide +kernel
theorem actual0322at180 : fitRange 3 2 2 c0322 180 10 = true := by decide +kernel
theorem actual0322at190 : fitRange 3 2 2 c0322 190 10 = true := by decide +kernel
theorem actual0322at200 : fitRange 3 2 2 c0322 200 10 = true := by decide +kernel
theorem actual0322at210 : fitRange 3 2 2 c0322 210 10 = true := by decide +kernel
theorem actual0322at220 : fitRange 3 2 2 c0322 220 10 = true := by decide +kernel
theorem actual0322at230 : fitRange 3 2 2 c0322 230 10 = true := by decide +kernel
theorem actual0322at240 : fitRange 3 2 2 c0322 240 10 = true := by decide +kernel
theorem actual0322at250 : fitRange 3 2 2 c0322 250 10 = true := by decide +kernel
theorem actual0322at260 : fitRange 3 2 2 c0322 260 10 = true := by decide +kernel
theorem actual0322at270 : fitRange 3 2 2 c0322 270 10 = true := by decide +kernel
theorem actual0322at280 : fitRange 3 2 2 c0322 280 8 = true := by decide +kernel

theorem fitted0322 : Fitted 3 2 2 c0322 := by
  have h : central 3 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0322at0 (fit_append (x:=10) (y:=10) actual0322at10 actual0322at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0322at30 actual0322at40) (fit_append (x:=10) (y:=10) actual0322at50 actual0322at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0322at70 (fit_append (x:=10) (y:=10) actual0322at80 actual0322at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0322at100 actual0322at110) (fit_append (x:=10) (y:=10) actual0322at120 actual0322at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0322at140 (fit_append (x:=10) (y:=10) actual0322at150 actual0322at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0322at170 actual0322at180) (fit_append (x:=10) (y:=10) actual0322at190 actual0322at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0322at210 actual0322at220) (fit_append (x:=10) (y:=10) actual0322at230 actual0322at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0322at250 actual0322at260) (fit_append (x:=10) (y:=8) actual0322at270 actual0322at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0322
