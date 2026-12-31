import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0310

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0310at0 : fitRange 3 1 0 c0310 0 10 = true := by decide +kernel
theorem actual0310at10 : fitRange 3 1 0 c0310 10 10 = true := by decide +kernel
theorem actual0310at20 : fitRange 3 1 0 c0310 20 10 = true := by decide +kernel
theorem actual0310at30 : fitRange 3 1 0 c0310 30 10 = true := by decide +kernel
theorem actual0310at40 : fitRange 3 1 0 c0310 40 10 = true := by decide +kernel
theorem actual0310at50 : fitRange 3 1 0 c0310 50 10 = true := by decide +kernel
theorem actual0310at60 : fitRange 3 1 0 c0310 60 10 = true := by decide +kernel
theorem actual0310at70 : fitRange 3 1 0 c0310 70 10 = true := by decide +kernel
theorem actual0310at80 : fitRange 3 1 0 c0310 80 10 = true := by decide +kernel
theorem actual0310at90 : fitRange 3 1 0 c0310 90 10 = true := by decide +kernel
theorem actual0310at100 : fitRange 3 1 0 c0310 100 10 = true := by decide +kernel
theorem actual0310at110 : fitRange 3 1 0 c0310 110 10 = true := by decide +kernel
theorem actual0310at120 : fitRange 3 1 0 c0310 120 10 = true := by decide +kernel
theorem actual0310at130 : fitRange 3 1 0 c0310 130 10 = true := by decide +kernel
theorem actual0310at140 : fitRange 3 1 0 c0310 140 10 = true := by decide +kernel
theorem actual0310at150 : fitRange 3 1 0 c0310 150 10 = true := by decide +kernel
theorem actual0310at160 : fitRange 3 1 0 c0310 160 10 = true := by decide +kernel
theorem actual0310at170 : fitRange 3 1 0 c0310 170 10 = true := by decide +kernel
theorem actual0310at180 : fitRange 3 1 0 c0310 180 10 = true := by decide +kernel
theorem actual0310at190 : fitRange 3 1 0 c0310 190 10 = true := by decide +kernel
theorem actual0310at200 : fitRange 3 1 0 c0310 200 10 = true := by decide +kernel
theorem actual0310at210 : fitRange 3 1 0 c0310 210 10 = true := by decide +kernel
theorem actual0310at220 : fitRange 3 1 0 c0310 220 10 = true := by decide +kernel
theorem actual0310at230 : fitRange 3 1 0 c0310 230 10 = true := by decide +kernel
theorem actual0310at240 : fitRange 3 1 0 c0310 240 10 = true := by decide +kernel
theorem actual0310at250 : fitRange 3 1 0 c0310 250 10 = true := by decide +kernel
theorem actual0310at260 : fitRange 3 1 0 c0310 260 10 = true := by decide +kernel
theorem actual0310at270 : fitRange 3 1 0 c0310 270 10 = true := by decide +kernel
theorem actual0310at280 : fitRange 3 1 0 c0310 280 8 = true := by decide +kernel

theorem fitted0310 : Fitted 3 1 0 c0310 := by
  have h : central 3 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0310at0 (fit_append (x:=10) (y:=10) actual0310at10 actual0310at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0310at30 actual0310at40) (fit_append (x:=10) (y:=10) actual0310at50 actual0310at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0310at70 (fit_append (x:=10) (y:=10) actual0310at80 actual0310at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0310at100 actual0310at110) (fit_append (x:=10) (y:=10) actual0310at120 actual0310at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0310at140 (fit_append (x:=10) (y:=10) actual0310at150 actual0310at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0310at170 actual0310at180) (fit_append (x:=10) (y:=10) actual0310at190 actual0310at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0310at210 actual0310at220) (fit_append (x:=10) (y:=10) actual0310at230 actual0310at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0310at250 actual0310at260) (fit_append (x:=10) (y:=8) actual0310at270 actual0310at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0310
