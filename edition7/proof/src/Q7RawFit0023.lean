import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0023

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0023at0 : fitRange 0 2 3 c0023 0 10 = true := by decide +kernel
theorem actual0023at10 : fitRange 0 2 3 c0023 10 10 = true := by decide +kernel
theorem actual0023at20 : fitRange 0 2 3 c0023 20 10 = true := by decide +kernel
theorem actual0023at30 : fitRange 0 2 3 c0023 30 10 = true := by decide +kernel
theorem actual0023at40 : fitRange 0 2 3 c0023 40 10 = true := by decide +kernel
theorem actual0023at50 : fitRange 0 2 3 c0023 50 10 = true := by decide +kernel
theorem actual0023at60 : fitRange 0 2 3 c0023 60 10 = true := by decide +kernel
theorem actual0023at70 : fitRange 0 2 3 c0023 70 10 = true := by decide +kernel
theorem actual0023at80 : fitRange 0 2 3 c0023 80 10 = true := by decide +kernel
theorem actual0023at90 : fitRange 0 2 3 c0023 90 10 = true := by decide +kernel
theorem actual0023at100 : fitRange 0 2 3 c0023 100 10 = true := by decide +kernel
theorem actual0023at110 : fitRange 0 2 3 c0023 110 10 = true := by decide +kernel
theorem actual0023at120 : fitRange 0 2 3 c0023 120 10 = true := by decide +kernel
theorem actual0023at130 : fitRange 0 2 3 c0023 130 10 = true := by decide +kernel
theorem actual0023at140 : fitRange 0 2 3 c0023 140 10 = true := by decide +kernel
theorem actual0023at150 : fitRange 0 2 3 c0023 150 10 = true := by decide +kernel
theorem actual0023at160 : fitRange 0 2 3 c0023 160 10 = true := by decide +kernel
theorem actual0023at170 : fitRange 0 2 3 c0023 170 10 = true := by decide +kernel
theorem actual0023at180 : fitRange 0 2 3 c0023 180 10 = true := by decide +kernel
theorem actual0023at190 : fitRange 0 2 3 c0023 190 10 = true := by decide +kernel
theorem actual0023at200 : fitRange 0 2 3 c0023 200 10 = true := by decide +kernel
theorem actual0023at210 : fitRange 0 2 3 c0023 210 10 = true := by decide +kernel
theorem actual0023at220 : fitRange 0 2 3 c0023 220 10 = true := by decide +kernel
theorem actual0023at230 : fitRange 0 2 3 c0023 230 10 = true := by decide +kernel
theorem actual0023at240 : fitRange 0 2 3 c0023 240 10 = true := by decide +kernel
theorem actual0023at250 : fitRange 0 2 3 c0023 250 10 = true := by decide +kernel
theorem actual0023at260 : fitRange 0 2 3 c0023 260 10 = true := by decide +kernel
theorem actual0023at270 : fitRange 0 2 3 c0023 270 6 = true := by decide +kernel

theorem fitted0023 : Fitted 0 2 3 c0023 := by
  have h : central 0 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0023at0 (fit_append (x:=10) (y:=10) actual0023at10 actual0023at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0023at30 actual0023at40) (fit_append (x:=10) (y:=10) actual0023at50 actual0023at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0023at70 (fit_append (x:=10) (y:=10) actual0023at80 actual0023at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0023at100 actual0023at110) (fit_append (x:=10) (y:=10) actual0023at120 actual0023at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0023at140 (fit_append (x:=10) (y:=10) actual0023at150 actual0023at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0023at170 actual0023at180) (fit_append (x:=10) (y:=10) actual0023at190 actual0023at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0023at210 (fit_append (x:=10) (y:=10) actual0023at220 actual0023at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0023at240 actual0023at250) (fit_append (x:=10) (y:=6) actual0023at260 actual0023at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0023
