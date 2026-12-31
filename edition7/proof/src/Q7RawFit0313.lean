import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0313

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0313at0 : fitRange 3 1 3 c0313 0 10 = true := by decide +kernel
theorem actual0313at10 : fitRange 3 1 3 c0313 10 10 = true := by decide +kernel
theorem actual0313at20 : fitRange 3 1 3 c0313 20 10 = true := by decide +kernel
theorem actual0313at30 : fitRange 3 1 3 c0313 30 10 = true := by decide +kernel
theorem actual0313at40 : fitRange 3 1 3 c0313 40 10 = true := by decide +kernel
theorem actual0313at50 : fitRange 3 1 3 c0313 50 10 = true := by decide +kernel
theorem actual0313at60 : fitRange 3 1 3 c0313 60 10 = true := by decide +kernel
theorem actual0313at70 : fitRange 3 1 3 c0313 70 10 = true := by decide +kernel
theorem actual0313at80 : fitRange 3 1 3 c0313 80 10 = true := by decide +kernel
theorem actual0313at90 : fitRange 3 1 3 c0313 90 10 = true := by decide +kernel
theorem actual0313at100 : fitRange 3 1 3 c0313 100 10 = true := by decide +kernel
theorem actual0313at110 : fitRange 3 1 3 c0313 110 10 = true := by decide +kernel
theorem actual0313at120 : fitRange 3 1 3 c0313 120 10 = true := by decide +kernel
theorem actual0313at130 : fitRange 3 1 3 c0313 130 10 = true := by decide +kernel
theorem actual0313at140 : fitRange 3 1 3 c0313 140 10 = true := by decide +kernel
theorem actual0313at150 : fitRange 3 1 3 c0313 150 10 = true := by decide +kernel
theorem actual0313at160 : fitRange 3 1 3 c0313 160 10 = true := by decide +kernel
theorem actual0313at170 : fitRange 3 1 3 c0313 170 10 = true := by decide +kernel
theorem actual0313at180 : fitRange 3 1 3 c0313 180 10 = true := by decide +kernel
theorem actual0313at190 : fitRange 3 1 3 c0313 190 10 = true := by decide +kernel
theorem actual0313at200 : fitRange 3 1 3 c0313 200 10 = true := by decide +kernel
theorem actual0313at210 : fitRange 3 1 3 c0313 210 10 = true := by decide +kernel
theorem actual0313at220 : fitRange 3 1 3 c0313 220 10 = true := by decide +kernel
theorem actual0313at230 : fitRange 3 1 3 c0313 230 10 = true := by decide +kernel
theorem actual0313at240 : fitRange 3 1 3 c0313 240 10 = true := by decide +kernel
theorem actual0313at250 : fitRange 3 1 3 c0313 250 10 = true := by decide +kernel
theorem actual0313at260 : fitRange 3 1 3 c0313 260 10 = true := by decide +kernel
theorem actual0313at270 : fitRange 3 1 3 c0313 270 10 = true := by decide +kernel
theorem actual0313at280 : fitRange 3 1 3 c0313 280 8 = true := by decide +kernel

theorem fitted0313 : Fitted 3 1 3 c0313 := by
  have h : central 3 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0313at0 (fit_append (x:=10) (y:=10) actual0313at10 actual0313at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0313at30 actual0313at40) (fit_append (x:=10) (y:=10) actual0313at50 actual0313at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0313at70 (fit_append (x:=10) (y:=10) actual0313at80 actual0313at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0313at100 actual0313at110) (fit_append (x:=10) (y:=10) actual0313at120 actual0313at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0313at140 (fit_append (x:=10) (y:=10) actual0313at150 actual0313at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0313at170 actual0313at180) (fit_append (x:=10) (y:=10) actual0313at190 actual0313at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0313at210 actual0313at220) (fit_append (x:=10) (y:=10) actual0313at230 actual0313at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0313at250 actual0313at260) (fit_append (x:=10) (y:=8) actual0313at270 actual0313at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0313
