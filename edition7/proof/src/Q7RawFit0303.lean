import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0303

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0303at0 : fitRange 3 0 3 c0303 0 10 = true := by decide +kernel
theorem actual0303at10 : fitRange 3 0 3 c0303 10 10 = true := by decide +kernel
theorem actual0303at20 : fitRange 3 0 3 c0303 20 10 = true := by decide +kernel
theorem actual0303at30 : fitRange 3 0 3 c0303 30 10 = true := by decide +kernel
theorem actual0303at40 : fitRange 3 0 3 c0303 40 10 = true := by decide +kernel
theorem actual0303at50 : fitRange 3 0 3 c0303 50 10 = true := by decide +kernel
theorem actual0303at60 : fitRange 3 0 3 c0303 60 10 = true := by decide +kernel
theorem actual0303at70 : fitRange 3 0 3 c0303 70 10 = true := by decide +kernel
theorem actual0303at80 : fitRange 3 0 3 c0303 80 10 = true := by decide +kernel
theorem actual0303at90 : fitRange 3 0 3 c0303 90 10 = true := by decide +kernel
theorem actual0303at100 : fitRange 3 0 3 c0303 100 10 = true := by decide +kernel
theorem actual0303at110 : fitRange 3 0 3 c0303 110 10 = true := by decide +kernel
theorem actual0303at120 : fitRange 3 0 3 c0303 120 10 = true := by decide +kernel
theorem actual0303at130 : fitRange 3 0 3 c0303 130 10 = true := by decide +kernel
theorem actual0303at140 : fitRange 3 0 3 c0303 140 10 = true := by decide +kernel
theorem actual0303at150 : fitRange 3 0 3 c0303 150 10 = true := by decide +kernel
theorem actual0303at160 : fitRange 3 0 3 c0303 160 10 = true := by decide +kernel
theorem actual0303at170 : fitRange 3 0 3 c0303 170 10 = true := by decide +kernel
theorem actual0303at180 : fitRange 3 0 3 c0303 180 10 = true := by decide +kernel
theorem actual0303at190 : fitRange 3 0 3 c0303 190 10 = true := by decide +kernel
theorem actual0303at200 : fitRange 3 0 3 c0303 200 10 = true := by decide +kernel
theorem actual0303at210 : fitRange 3 0 3 c0303 210 10 = true := by decide +kernel
theorem actual0303at220 : fitRange 3 0 3 c0303 220 10 = true := by decide +kernel
theorem actual0303at230 : fitRange 3 0 3 c0303 230 10 = true := by decide +kernel
theorem actual0303at240 : fitRange 3 0 3 c0303 240 10 = true := by decide +kernel
theorem actual0303at250 : fitRange 3 0 3 c0303 250 10 = true := by decide +kernel
theorem actual0303at260 : fitRange 3 0 3 c0303 260 10 = true := by decide +kernel
theorem actual0303at270 : fitRange 3 0 3 c0303 270 10 = true := by decide +kernel
theorem actual0303at280 : fitRange 3 0 3 c0303 280 8 = true := by decide +kernel

theorem fitted0303 : Fitted 3 0 3 c0303 := by
  have h : central 3 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0303at0 (fit_append (x:=10) (y:=10) actual0303at10 actual0303at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0303at30 actual0303at40) (fit_append (x:=10) (y:=10) actual0303at50 actual0303at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0303at70 (fit_append (x:=10) (y:=10) actual0303at80 actual0303at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0303at100 actual0303at110) (fit_append (x:=10) (y:=10) actual0303at120 actual0303at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0303at140 (fit_append (x:=10) (y:=10) actual0303at150 actual0303at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0303at170 actual0303at180) (fit_append (x:=10) (y:=10) actual0303at190 actual0303at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0303at210 actual0303at220) (fit_append (x:=10) (y:=10) actual0303at230 actual0303at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0303at250 actual0303at260) (fit_append (x:=10) (y:=8) actual0303at270 actual0303at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0303
