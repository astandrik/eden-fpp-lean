import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0331

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0331at0 : fitRange 3 3 1 c0331 0 10 = true := by decide +kernel
theorem actual0331at10 : fitRange 3 3 1 c0331 10 10 = true := by decide +kernel
theorem actual0331at20 : fitRange 3 3 1 c0331 20 10 = true := by decide +kernel
theorem actual0331at30 : fitRange 3 3 1 c0331 30 10 = true := by decide +kernel
theorem actual0331at40 : fitRange 3 3 1 c0331 40 10 = true := by decide +kernel
theorem actual0331at50 : fitRange 3 3 1 c0331 50 10 = true := by decide +kernel
theorem actual0331at60 : fitRange 3 3 1 c0331 60 10 = true := by decide +kernel
theorem actual0331at70 : fitRange 3 3 1 c0331 70 10 = true := by decide +kernel
theorem actual0331at80 : fitRange 3 3 1 c0331 80 10 = true := by decide +kernel
theorem actual0331at90 : fitRange 3 3 1 c0331 90 10 = true := by decide +kernel
theorem actual0331at100 : fitRange 3 3 1 c0331 100 10 = true := by decide +kernel
theorem actual0331at110 : fitRange 3 3 1 c0331 110 10 = true := by decide +kernel
theorem actual0331at120 : fitRange 3 3 1 c0331 120 10 = true := by decide +kernel
theorem actual0331at130 : fitRange 3 3 1 c0331 130 10 = true := by decide +kernel
theorem actual0331at140 : fitRange 3 3 1 c0331 140 10 = true := by decide +kernel
theorem actual0331at150 : fitRange 3 3 1 c0331 150 10 = true := by decide +kernel
theorem actual0331at160 : fitRange 3 3 1 c0331 160 10 = true := by decide +kernel
theorem actual0331at170 : fitRange 3 3 1 c0331 170 10 = true := by decide +kernel
theorem actual0331at180 : fitRange 3 3 1 c0331 180 10 = true := by decide +kernel
theorem actual0331at190 : fitRange 3 3 1 c0331 190 10 = true := by decide +kernel
theorem actual0331at200 : fitRange 3 3 1 c0331 200 10 = true := by decide +kernel
theorem actual0331at210 : fitRange 3 3 1 c0331 210 10 = true := by decide +kernel
theorem actual0331at220 : fitRange 3 3 1 c0331 220 10 = true := by decide +kernel
theorem actual0331at230 : fitRange 3 3 1 c0331 230 10 = true := by decide +kernel
theorem actual0331at240 : fitRange 3 3 1 c0331 240 10 = true := by decide +kernel
theorem actual0331at250 : fitRange 3 3 1 c0331 250 10 = true := by decide +kernel
theorem actual0331at260 : fitRange 3 3 1 c0331 260 10 = true := by decide +kernel
theorem actual0331at270 : fitRange 3 3 1 c0331 270 10 = true := by decide +kernel
theorem actual0331at280 : fitRange 3 3 1 c0331 280 8 = true := by decide +kernel

theorem fitted0331 : Fitted 3 3 1 c0331 := by
  have h : central 3 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0331at0 (fit_append (x:=10) (y:=10) actual0331at10 actual0331at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0331at30 actual0331at40) (fit_append (x:=10) (y:=10) actual0331at50 actual0331at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0331at70 (fit_append (x:=10) (y:=10) actual0331at80 actual0331at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0331at100 actual0331at110) (fit_append (x:=10) (y:=10) actual0331at120 actual0331at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0331at140 (fit_append (x:=10) (y:=10) actual0331at150 actual0331at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0331at170 actual0331at180) (fit_append (x:=10) (y:=10) actual0331at190 actual0331at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0331at210 actual0331at220) (fit_append (x:=10) (y:=10) actual0331at230 actual0331at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0331at250 actual0331at260) (fit_append (x:=10) (y:=8) actual0331at270 actual0331at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0331
