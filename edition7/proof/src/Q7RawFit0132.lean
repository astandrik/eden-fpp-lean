import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0132

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0132at0 : fitRange 1 3 2 c0132 0 10 = true := by decide +kernel
theorem actual0132at10 : fitRange 1 3 2 c0132 10 10 = true := by decide +kernel
theorem actual0132at20 : fitRange 1 3 2 c0132 20 10 = true := by decide +kernel
theorem actual0132at30 : fitRange 1 3 2 c0132 30 10 = true := by decide +kernel
theorem actual0132at40 : fitRange 1 3 2 c0132 40 10 = true := by decide +kernel
theorem actual0132at50 : fitRange 1 3 2 c0132 50 10 = true := by decide +kernel
theorem actual0132at60 : fitRange 1 3 2 c0132 60 10 = true := by decide +kernel
theorem actual0132at70 : fitRange 1 3 2 c0132 70 10 = true := by decide +kernel
theorem actual0132at80 : fitRange 1 3 2 c0132 80 10 = true := by decide +kernel
theorem actual0132at90 : fitRange 1 3 2 c0132 90 10 = true := by decide +kernel
theorem actual0132at100 : fitRange 1 3 2 c0132 100 10 = true := by decide +kernel
theorem actual0132at110 : fitRange 1 3 2 c0132 110 10 = true := by decide +kernel
theorem actual0132at120 : fitRange 1 3 2 c0132 120 10 = true := by decide +kernel
theorem actual0132at130 : fitRange 1 3 2 c0132 130 10 = true := by decide +kernel
theorem actual0132at140 : fitRange 1 3 2 c0132 140 10 = true := by decide +kernel
theorem actual0132at150 : fitRange 1 3 2 c0132 150 10 = true := by decide +kernel
theorem actual0132at160 : fitRange 1 3 2 c0132 160 10 = true := by decide +kernel
theorem actual0132at170 : fitRange 1 3 2 c0132 170 10 = true := by decide +kernel
theorem actual0132at180 : fitRange 1 3 2 c0132 180 10 = true := by decide +kernel
theorem actual0132at190 : fitRange 1 3 2 c0132 190 10 = true := by decide +kernel
theorem actual0132at200 : fitRange 1 3 2 c0132 200 10 = true := by decide +kernel
theorem actual0132at210 : fitRange 1 3 2 c0132 210 10 = true := by decide +kernel
theorem actual0132at220 : fitRange 1 3 2 c0132 220 10 = true := by decide +kernel
theorem actual0132at230 : fitRange 1 3 2 c0132 230 10 = true := by decide +kernel
theorem actual0132at240 : fitRange 1 3 2 c0132 240 10 = true := by decide +kernel
theorem actual0132at250 : fitRange 1 3 2 c0132 250 10 = true := by decide +kernel
theorem actual0132at260 : fitRange 1 3 2 c0132 260 10 = true := by decide +kernel
theorem actual0132at270 : fitRange 1 3 2 c0132 270 10 = true := by decide +kernel

theorem fitted0132 : Fitted 1 3 2 c0132 := by
  have h : central 1 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0132at0 (fit_append (x:=10) (y:=10) actual0132at10 actual0132at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0132at30 actual0132at40) (fit_append (x:=10) (y:=10) actual0132at50 actual0132at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0132at70 (fit_append (x:=10) (y:=10) actual0132at80 actual0132at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0132at100 actual0132at110) (fit_append (x:=10) (y:=10) actual0132at120 actual0132at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0132at140 (fit_append (x:=10) (y:=10) actual0132at150 actual0132at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0132at170 actual0132at180) (fit_append (x:=10) (y:=10) actual0132at190 actual0132at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0132at210 (fit_append (x:=10) (y:=10) actual0132at220 actual0132at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0132at240 actual0132at250) (fit_append (x:=10) (y:=10) actual0132at260 actual0132at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0132
