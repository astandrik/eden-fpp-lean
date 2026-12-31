import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0302

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0302at0 : fitRange 3 0 2 c0302 0 10 = true := by decide +kernel
theorem actual0302at10 : fitRange 3 0 2 c0302 10 10 = true := by decide +kernel
theorem actual0302at20 : fitRange 3 0 2 c0302 20 10 = true := by decide +kernel
theorem actual0302at30 : fitRange 3 0 2 c0302 30 10 = true := by decide +kernel
theorem actual0302at40 : fitRange 3 0 2 c0302 40 10 = true := by decide +kernel
theorem actual0302at50 : fitRange 3 0 2 c0302 50 10 = true := by decide +kernel
theorem actual0302at60 : fitRange 3 0 2 c0302 60 10 = true := by decide +kernel
theorem actual0302at70 : fitRange 3 0 2 c0302 70 10 = true := by decide +kernel
theorem actual0302at80 : fitRange 3 0 2 c0302 80 10 = true := by decide +kernel
theorem actual0302at90 : fitRange 3 0 2 c0302 90 10 = true := by decide +kernel
theorem actual0302at100 : fitRange 3 0 2 c0302 100 10 = true := by decide +kernel
theorem actual0302at110 : fitRange 3 0 2 c0302 110 10 = true := by decide +kernel
theorem actual0302at120 : fitRange 3 0 2 c0302 120 10 = true := by decide +kernel
theorem actual0302at130 : fitRange 3 0 2 c0302 130 10 = true := by decide +kernel
theorem actual0302at140 : fitRange 3 0 2 c0302 140 10 = true := by decide +kernel
theorem actual0302at150 : fitRange 3 0 2 c0302 150 10 = true := by decide +kernel
theorem actual0302at160 : fitRange 3 0 2 c0302 160 10 = true := by decide +kernel
theorem actual0302at170 : fitRange 3 0 2 c0302 170 10 = true := by decide +kernel
theorem actual0302at180 : fitRange 3 0 2 c0302 180 10 = true := by decide +kernel
theorem actual0302at190 : fitRange 3 0 2 c0302 190 10 = true := by decide +kernel
theorem actual0302at200 : fitRange 3 0 2 c0302 200 10 = true := by decide +kernel
theorem actual0302at210 : fitRange 3 0 2 c0302 210 10 = true := by decide +kernel
theorem actual0302at220 : fitRange 3 0 2 c0302 220 10 = true := by decide +kernel
theorem actual0302at230 : fitRange 3 0 2 c0302 230 10 = true := by decide +kernel
theorem actual0302at240 : fitRange 3 0 2 c0302 240 10 = true := by decide +kernel
theorem actual0302at250 : fitRange 3 0 2 c0302 250 10 = true := by decide +kernel
theorem actual0302at260 : fitRange 3 0 2 c0302 260 10 = true := by decide +kernel
theorem actual0302at270 : fitRange 3 0 2 c0302 270 10 = true := by decide +kernel
theorem actual0302at280 : fitRange 3 0 2 c0302 280 8 = true := by decide +kernel

theorem fitted0302 : Fitted 3 0 2 c0302 := by
  have h : central 3 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0302at0 (fit_append (x:=10) (y:=10) actual0302at10 actual0302at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0302at30 actual0302at40) (fit_append (x:=10) (y:=10) actual0302at50 actual0302at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0302at70 (fit_append (x:=10) (y:=10) actual0302at80 actual0302at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0302at100 actual0302at110) (fit_append (x:=10) (y:=10) actual0302at120 actual0302at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0302at140 (fit_append (x:=10) (y:=10) actual0302at150 actual0302at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0302at170 actual0302at180) (fit_append (x:=10) (y:=10) actual0302at190 actual0302at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0302at210 actual0302at220) (fit_append (x:=10) (y:=10) actual0302at230 actual0302at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0302at250 actual0302at260) (fit_append (x:=10) (y:=8) actual0302at270 actual0302at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0302
