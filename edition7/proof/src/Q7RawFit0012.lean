import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0012

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0012at0 : fitRange 0 1 2 c0012 0 10 = true := by decide +kernel
theorem actual0012at10 : fitRange 0 1 2 c0012 10 10 = true := by decide +kernel
theorem actual0012at20 : fitRange 0 1 2 c0012 20 10 = true := by decide +kernel
theorem actual0012at30 : fitRange 0 1 2 c0012 30 10 = true := by decide +kernel
theorem actual0012at40 : fitRange 0 1 2 c0012 40 10 = true := by decide +kernel
theorem actual0012at50 : fitRange 0 1 2 c0012 50 10 = true := by decide +kernel
theorem actual0012at60 : fitRange 0 1 2 c0012 60 10 = true := by decide +kernel
theorem actual0012at70 : fitRange 0 1 2 c0012 70 10 = true := by decide +kernel
theorem actual0012at80 : fitRange 0 1 2 c0012 80 10 = true := by decide +kernel
theorem actual0012at90 : fitRange 0 1 2 c0012 90 10 = true := by decide +kernel
theorem actual0012at100 : fitRange 0 1 2 c0012 100 10 = true := by decide +kernel
theorem actual0012at110 : fitRange 0 1 2 c0012 110 10 = true := by decide +kernel
theorem actual0012at120 : fitRange 0 1 2 c0012 120 10 = true := by decide +kernel
theorem actual0012at130 : fitRange 0 1 2 c0012 130 10 = true := by decide +kernel
theorem actual0012at140 : fitRange 0 1 2 c0012 140 10 = true := by decide +kernel
theorem actual0012at150 : fitRange 0 1 2 c0012 150 10 = true := by decide +kernel
theorem actual0012at160 : fitRange 0 1 2 c0012 160 10 = true := by decide +kernel
theorem actual0012at170 : fitRange 0 1 2 c0012 170 10 = true := by decide +kernel
theorem actual0012at180 : fitRange 0 1 2 c0012 180 10 = true := by decide +kernel
theorem actual0012at190 : fitRange 0 1 2 c0012 190 10 = true := by decide +kernel
theorem actual0012at200 : fitRange 0 1 2 c0012 200 10 = true := by decide +kernel
theorem actual0012at210 : fitRange 0 1 2 c0012 210 10 = true := by decide +kernel
theorem actual0012at220 : fitRange 0 1 2 c0012 220 10 = true := by decide +kernel
theorem actual0012at230 : fitRange 0 1 2 c0012 230 10 = true := by decide +kernel
theorem actual0012at240 : fitRange 0 1 2 c0012 240 10 = true := by decide +kernel
theorem actual0012at250 : fitRange 0 1 2 c0012 250 10 = true := by decide +kernel
theorem actual0012at260 : fitRange 0 1 2 c0012 260 10 = true := by decide +kernel
theorem actual0012at270 : fitRange 0 1 2 c0012 270 6 = true := by decide +kernel

theorem fitted0012 : Fitted 0 1 2 c0012 := by
  have h : central 0 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0012at0 (fit_append (x:=10) (y:=10) actual0012at10 actual0012at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0012at30 actual0012at40) (fit_append (x:=10) (y:=10) actual0012at50 actual0012at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0012at70 (fit_append (x:=10) (y:=10) actual0012at80 actual0012at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0012at100 actual0012at110) (fit_append (x:=10) (y:=10) actual0012at120 actual0012at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0012at140 (fit_append (x:=10) (y:=10) actual0012at150 actual0012at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0012at170 actual0012at180) (fit_append (x:=10) (y:=10) actual0012at190 actual0012at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0012at210 (fit_append (x:=10) (y:=10) actual0012at220 actual0012at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0012at240 actual0012at250) (fit_append (x:=10) (y:=6) actual0012at260 actual0012at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0012
