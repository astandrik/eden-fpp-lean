import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0011

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0011at0 : fitRange 0 1 1 c0011 0 10 = true := by decide +kernel
theorem actual0011at10 : fitRange 0 1 1 c0011 10 10 = true := by decide +kernel
theorem actual0011at20 : fitRange 0 1 1 c0011 20 10 = true := by decide +kernel
theorem actual0011at30 : fitRange 0 1 1 c0011 30 10 = true := by decide +kernel
theorem actual0011at40 : fitRange 0 1 1 c0011 40 10 = true := by decide +kernel
theorem actual0011at50 : fitRange 0 1 1 c0011 50 10 = true := by decide +kernel
theorem actual0011at60 : fitRange 0 1 1 c0011 60 10 = true := by decide +kernel
theorem actual0011at70 : fitRange 0 1 1 c0011 70 10 = true := by decide +kernel
theorem actual0011at80 : fitRange 0 1 1 c0011 80 10 = true := by decide +kernel
theorem actual0011at90 : fitRange 0 1 1 c0011 90 10 = true := by decide +kernel
theorem actual0011at100 : fitRange 0 1 1 c0011 100 10 = true := by decide +kernel
theorem actual0011at110 : fitRange 0 1 1 c0011 110 10 = true := by decide +kernel
theorem actual0011at120 : fitRange 0 1 1 c0011 120 10 = true := by decide +kernel
theorem actual0011at130 : fitRange 0 1 1 c0011 130 10 = true := by decide +kernel
theorem actual0011at140 : fitRange 0 1 1 c0011 140 10 = true := by decide +kernel
theorem actual0011at150 : fitRange 0 1 1 c0011 150 10 = true := by decide +kernel
theorem actual0011at160 : fitRange 0 1 1 c0011 160 10 = true := by decide +kernel
theorem actual0011at170 : fitRange 0 1 1 c0011 170 10 = true := by decide +kernel
theorem actual0011at180 : fitRange 0 1 1 c0011 180 10 = true := by decide +kernel
theorem actual0011at190 : fitRange 0 1 1 c0011 190 10 = true := by decide +kernel
theorem actual0011at200 : fitRange 0 1 1 c0011 200 10 = true := by decide +kernel
theorem actual0011at210 : fitRange 0 1 1 c0011 210 10 = true := by decide +kernel
theorem actual0011at220 : fitRange 0 1 1 c0011 220 10 = true := by decide +kernel
theorem actual0011at230 : fitRange 0 1 1 c0011 230 10 = true := by decide +kernel
theorem actual0011at240 : fitRange 0 1 1 c0011 240 10 = true := by decide +kernel
theorem actual0011at250 : fitRange 0 1 1 c0011 250 10 = true := by decide +kernel
theorem actual0011at260 : fitRange 0 1 1 c0011 260 10 = true := by decide +kernel
theorem actual0011at270 : fitRange 0 1 1 c0011 270 6 = true := by decide +kernel

theorem fitted0011 : Fitted 0 1 1 c0011 := by
  have h : central 0 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0011at0 (fit_append (x:=10) (y:=10) actual0011at10 actual0011at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0011at30 actual0011at40) (fit_append (x:=10) (y:=10) actual0011at50 actual0011at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0011at70 (fit_append (x:=10) (y:=10) actual0011at80 actual0011at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0011at100 actual0011at110) (fit_append (x:=10) (y:=10) actual0011at120 actual0011at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0011at140 (fit_append (x:=10) (y:=10) actual0011at150 actual0011at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0011at170 actual0011at180) (fit_append (x:=10) (y:=10) actual0011at190 actual0011at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0011at210 (fit_append (x:=10) (y:=10) actual0011at220 actual0011at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0011at240 actual0011at250) (fit_append (x:=10) (y:=6) actual0011at260 actual0011at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0011
