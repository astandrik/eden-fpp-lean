import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0133

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0133at0 : fitRange 1 3 3 c0133 0 10 = true := by decide +kernel
theorem actual0133at10 : fitRange 1 3 3 c0133 10 10 = true := by decide +kernel
theorem actual0133at20 : fitRange 1 3 3 c0133 20 10 = true := by decide +kernel
theorem actual0133at30 : fitRange 1 3 3 c0133 30 10 = true := by decide +kernel
theorem actual0133at40 : fitRange 1 3 3 c0133 40 10 = true := by decide +kernel
theorem actual0133at50 : fitRange 1 3 3 c0133 50 10 = true := by decide +kernel
theorem actual0133at60 : fitRange 1 3 3 c0133 60 10 = true := by decide +kernel
theorem actual0133at70 : fitRange 1 3 3 c0133 70 10 = true := by decide +kernel
theorem actual0133at80 : fitRange 1 3 3 c0133 80 10 = true := by decide +kernel
theorem actual0133at90 : fitRange 1 3 3 c0133 90 10 = true := by decide +kernel
theorem actual0133at100 : fitRange 1 3 3 c0133 100 10 = true := by decide +kernel
theorem actual0133at110 : fitRange 1 3 3 c0133 110 10 = true := by decide +kernel
theorem actual0133at120 : fitRange 1 3 3 c0133 120 10 = true := by decide +kernel
theorem actual0133at130 : fitRange 1 3 3 c0133 130 10 = true := by decide +kernel
theorem actual0133at140 : fitRange 1 3 3 c0133 140 10 = true := by decide +kernel
theorem actual0133at150 : fitRange 1 3 3 c0133 150 10 = true := by decide +kernel
theorem actual0133at160 : fitRange 1 3 3 c0133 160 10 = true := by decide +kernel
theorem actual0133at170 : fitRange 1 3 3 c0133 170 10 = true := by decide +kernel
theorem actual0133at180 : fitRange 1 3 3 c0133 180 10 = true := by decide +kernel
theorem actual0133at190 : fitRange 1 3 3 c0133 190 10 = true := by decide +kernel
theorem actual0133at200 : fitRange 1 3 3 c0133 200 10 = true := by decide +kernel
theorem actual0133at210 : fitRange 1 3 3 c0133 210 10 = true := by decide +kernel
theorem actual0133at220 : fitRange 1 3 3 c0133 220 10 = true := by decide +kernel
theorem actual0133at230 : fitRange 1 3 3 c0133 230 10 = true := by decide +kernel
theorem actual0133at240 : fitRange 1 3 3 c0133 240 10 = true := by decide +kernel
theorem actual0133at250 : fitRange 1 3 3 c0133 250 10 = true := by decide +kernel
theorem actual0133at260 : fitRange 1 3 3 c0133 260 10 = true := by decide +kernel
theorem actual0133at270 : fitRange 1 3 3 c0133 270 10 = true := by decide +kernel

theorem fitted0133 : Fitted 1 3 3 c0133 := by
  have h : central 1 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0133at0 (fit_append (x:=10) (y:=10) actual0133at10 actual0133at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0133at30 actual0133at40) (fit_append (x:=10) (y:=10) actual0133at50 actual0133at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0133at70 (fit_append (x:=10) (y:=10) actual0133at80 actual0133at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0133at100 actual0133at110) (fit_append (x:=10) (y:=10) actual0133at120 actual0133at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0133at140 (fit_append (x:=10) (y:=10) actual0133at150 actual0133at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0133at170 actual0133at180) (fit_append (x:=10) (y:=10) actual0133at190 actual0133at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0133at210 (fit_append (x:=10) (y:=10) actual0133at220 actual0133at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0133at240 actual0133at250) (fit_append (x:=10) (y:=10) actual0133at260 actual0133at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0133
