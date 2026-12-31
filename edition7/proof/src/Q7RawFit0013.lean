import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0013

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0013at0 : fitRange 0 1 3 c0013 0 10 = true := by decide +kernel
theorem actual0013at10 : fitRange 0 1 3 c0013 10 10 = true := by decide +kernel
theorem actual0013at20 : fitRange 0 1 3 c0013 20 10 = true := by decide +kernel
theorem actual0013at30 : fitRange 0 1 3 c0013 30 10 = true := by decide +kernel
theorem actual0013at40 : fitRange 0 1 3 c0013 40 10 = true := by decide +kernel
theorem actual0013at50 : fitRange 0 1 3 c0013 50 10 = true := by decide +kernel
theorem actual0013at60 : fitRange 0 1 3 c0013 60 10 = true := by decide +kernel
theorem actual0013at70 : fitRange 0 1 3 c0013 70 10 = true := by decide +kernel
theorem actual0013at80 : fitRange 0 1 3 c0013 80 10 = true := by decide +kernel
theorem actual0013at90 : fitRange 0 1 3 c0013 90 10 = true := by decide +kernel
theorem actual0013at100 : fitRange 0 1 3 c0013 100 10 = true := by decide +kernel
theorem actual0013at110 : fitRange 0 1 3 c0013 110 10 = true := by decide +kernel
theorem actual0013at120 : fitRange 0 1 3 c0013 120 10 = true := by decide +kernel
theorem actual0013at130 : fitRange 0 1 3 c0013 130 10 = true := by decide +kernel
theorem actual0013at140 : fitRange 0 1 3 c0013 140 10 = true := by decide +kernel
theorem actual0013at150 : fitRange 0 1 3 c0013 150 10 = true := by decide +kernel
theorem actual0013at160 : fitRange 0 1 3 c0013 160 10 = true := by decide +kernel
theorem actual0013at170 : fitRange 0 1 3 c0013 170 10 = true := by decide +kernel
theorem actual0013at180 : fitRange 0 1 3 c0013 180 10 = true := by decide +kernel
theorem actual0013at190 : fitRange 0 1 3 c0013 190 10 = true := by decide +kernel
theorem actual0013at200 : fitRange 0 1 3 c0013 200 10 = true := by decide +kernel
theorem actual0013at210 : fitRange 0 1 3 c0013 210 10 = true := by decide +kernel
theorem actual0013at220 : fitRange 0 1 3 c0013 220 10 = true := by decide +kernel
theorem actual0013at230 : fitRange 0 1 3 c0013 230 10 = true := by decide +kernel
theorem actual0013at240 : fitRange 0 1 3 c0013 240 10 = true := by decide +kernel
theorem actual0013at250 : fitRange 0 1 3 c0013 250 10 = true := by decide +kernel
theorem actual0013at260 : fitRange 0 1 3 c0013 260 10 = true := by decide +kernel
theorem actual0013at270 : fitRange 0 1 3 c0013 270 6 = true := by decide +kernel

theorem fitted0013 : Fitted 0 1 3 c0013 := by
  have h : central 0 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0013at0 (fit_append (x:=10) (y:=10) actual0013at10 actual0013at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0013at30 actual0013at40) (fit_append (x:=10) (y:=10) actual0013at50 actual0013at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0013at70 (fit_append (x:=10) (y:=10) actual0013at80 actual0013at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0013at100 actual0013at110) (fit_append (x:=10) (y:=10) actual0013at120 actual0013at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0013at140 (fit_append (x:=10) (y:=10) actual0013at150 actual0013at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0013at170 actual0013at180) (fit_append (x:=10) (y:=10) actual0013at190 actual0013at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0013at210 (fit_append (x:=10) (y:=10) actual0013at220 actual0013at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0013at240 actual0013at250) (fit_append (x:=10) (y:=6) actual0013at260 actual0013at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0013
