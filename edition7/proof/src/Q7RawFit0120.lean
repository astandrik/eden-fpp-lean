import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0120

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0120at0 : fitRange 1 2 0 c0120 0 10 = true := by decide +kernel
theorem actual0120at10 : fitRange 1 2 0 c0120 10 10 = true := by decide +kernel
theorem actual0120at20 : fitRange 1 2 0 c0120 20 10 = true := by decide +kernel
theorem actual0120at30 : fitRange 1 2 0 c0120 30 10 = true := by decide +kernel
theorem actual0120at40 : fitRange 1 2 0 c0120 40 10 = true := by decide +kernel
theorem actual0120at50 : fitRange 1 2 0 c0120 50 10 = true := by decide +kernel
theorem actual0120at60 : fitRange 1 2 0 c0120 60 10 = true := by decide +kernel
theorem actual0120at70 : fitRange 1 2 0 c0120 70 10 = true := by decide +kernel
theorem actual0120at80 : fitRange 1 2 0 c0120 80 10 = true := by decide +kernel
theorem actual0120at90 : fitRange 1 2 0 c0120 90 10 = true := by decide +kernel
theorem actual0120at100 : fitRange 1 2 0 c0120 100 10 = true := by decide +kernel
theorem actual0120at110 : fitRange 1 2 0 c0120 110 10 = true := by decide +kernel
theorem actual0120at120 : fitRange 1 2 0 c0120 120 10 = true := by decide +kernel
theorem actual0120at130 : fitRange 1 2 0 c0120 130 10 = true := by decide +kernel
theorem actual0120at140 : fitRange 1 2 0 c0120 140 10 = true := by decide +kernel
theorem actual0120at150 : fitRange 1 2 0 c0120 150 10 = true := by decide +kernel
theorem actual0120at160 : fitRange 1 2 0 c0120 160 10 = true := by decide +kernel
theorem actual0120at170 : fitRange 1 2 0 c0120 170 10 = true := by decide +kernel
theorem actual0120at180 : fitRange 1 2 0 c0120 180 10 = true := by decide +kernel
theorem actual0120at190 : fitRange 1 2 0 c0120 190 10 = true := by decide +kernel
theorem actual0120at200 : fitRange 1 2 0 c0120 200 10 = true := by decide +kernel
theorem actual0120at210 : fitRange 1 2 0 c0120 210 10 = true := by decide +kernel
theorem actual0120at220 : fitRange 1 2 0 c0120 220 10 = true := by decide +kernel
theorem actual0120at230 : fitRange 1 2 0 c0120 230 10 = true := by decide +kernel
theorem actual0120at240 : fitRange 1 2 0 c0120 240 10 = true := by decide +kernel
theorem actual0120at250 : fitRange 1 2 0 c0120 250 10 = true := by decide +kernel
theorem actual0120at260 : fitRange 1 2 0 c0120 260 10 = true := by decide +kernel
theorem actual0120at270 : fitRange 1 2 0 c0120 270 10 = true := by decide +kernel

theorem fitted0120 : Fitted 1 2 0 c0120 := by
  have h : central 1 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0120at0 (fit_append (x:=10) (y:=10) actual0120at10 actual0120at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0120at30 actual0120at40) (fit_append (x:=10) (y:=10) actual0120at50 actual0120at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0120at70 (fit_append (x:=10) (y:=10) actual0120at80 actual0120at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0120at100 actual0120at110) (fit_append (x:=10) (y:=10) actual0120at120 actual0120at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0120at140 (fit_append (x:=10) (y:=10) actual0120at150 actual0120at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0120at170 actual0120at180) (fit_append (x:=10) (y:=10) actual0120at190 actual0120at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0120at210 (fit_append (x:=10) (y:=10) actual0120at220 actual0120at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0120at240 actual0120at250) (fit_append (x:=10) (y:=10) actual0120at260 actual0120at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0120
