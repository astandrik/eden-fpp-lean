import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0001

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0001at0 : fitRange 0 0 1 c0001 0 10 = true := by decide +kernel
theorem actual0001at10 : fitRange 0 0 1 c0001 10 10 = true := by decide +kernel
theorem actual0001at20 : fitRange 0 0 1 c0001 20 10 = true := by decide +kernel
theorem actual0001at30 : fitRange 0 0 1 c0001 30 10 = true := by decide +kernel
theorem actual0001at40 : fitRange 0 0 1 c0001 40 10 = true := by decide +kernel
theorem actual0001at50 : fitRange 0 0 1 c0001 50 10 = true := by decide +kernel
theorem actual0001at60 : fitRange 0 0 1 c0001 60 10 = true := by decide +kernel
theorem actual0001at70 : fitRange 0 0 1 c0001 70 10 = true := by decide +kernel
theorem actual0001at80 : fitRange 0 0 1 c0001 80 10 = true := by decide +kernel
theorem actual0001at90 : fitRange 0 0 1 c0001 90 10 = true := by decide +kernel
theorem actual0001at100 : fitRange 0 0 1 c0001 100 10 = true := by decide +kernel
theorem actual0001at110 : fitRange 0 0 1 c0001 110 10 = true := by decide +kernel
theorem actual0001at120 : fitRange 0 0 1 c0001 120 10 = true := by decide +kernel
theorem actual0001at130 : fitRange 0 0 1 c0001 130 10 = true := by decide +kernel
theorem actual0001at140 : fitRange 0 0 1 c0001 140 10 = true := by decide +kernel
theorem actual0001at150 : fitRange 0 0 1 c0001 150 10 = true := by decide +kernel
theorem actual0001at160 : fitRange 0 0 1 c0001 160 10 = true := by decide +kernel
theorem actual0001at170 : fitRange 0 0 1 c0001 170 10 = true := by decide +kernel
theorem actual0001at180 : fitRange 0 0 1 c0001 180 10 = true := by decide +kernel
theorem actual0001at190 : fitRange 0 0 1 c0001 190 10 = true := by decide +kernel
theorem actual0001at200 : fitRange 0 0 1 c0001 200 10 = true := by decide +kernel
theorem actual0001at210 : fitRange 0 0 1 c0001 210 10 = true := by decide +kernel
theorem actual0001at220 : fitRange 0 0 1 c0001 220 10 = true := by decide +kernel
theorem actual0001at230 : fitRange 0 0 1 c0001 230 10 = true := by decide +kernel
theorem actual0001at240 : fitRange 0 0 1 c0001 240 10 = true := by decide +kernel
theorem actual0001at250 : fitRange 0 0 1 c0001 250 10 = true := by decide +kernel
theorem actual0001at260 : fitRange 0 0 1 c0001 260 10 = true := by decide +kernel
theorem actual0001at270 : fitRange 0 0 1 c0001 270 6 = true := by decide +kernel

theorem fitted0001 : Fitted 0 0 1 c0001 := by
  have h : central 0 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0001at0 (fit_append (x:=10) (y:=10) actual0001at10 actual0001at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0001at30 actual0001at40) (fit_append (x:=10) (y:=10) actual0001at50 actual0001at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0001at70 (fit_append (x:=10) (y:=10) actual0001at80 actual0001at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0001at100 actual0001at110) (fit_append (x:=10) (y:=10) actual0001at120 actual0001at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0001at140 (fit_append (x:=10) (y:=10) actual0001at150 actual0001at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0001at170 actual0001at180) (fit_append (x:=10) (y:=10) actual0001at190 actual0001at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0001at210 (fit_append (x:=10) (y:=10) actual0001at220 actual0001at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0001at240 actual0001at250) (fit_append (x:=10) (y:=6) actual0001at260 actual0001at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0001
