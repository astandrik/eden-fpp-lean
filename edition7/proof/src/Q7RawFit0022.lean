import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0022

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0022at0 : fitRange 0 2 2 c0022 0 10 = true := by decide +kernel
theorem actual0022at10 : fitRange 0 2 2 c0022 10 10 = true := by decide +kernel
theorem actual0022at20 : fitRange 0 2 2 c0022 20 10 = true := by decide +kernel
theorem actual0022at30 : fitRange 0 2 2 c0022 30 10 = true := by decide +kernel
theorem actual0022at40 : fitRange 0 2 2 c0022 40 10 = true := by decide +kernel
theorem actual0022at50 : fitRange 0 2 2 c0022 50 10 = true := by decide +kernel
theorem actual0022at60 : fitRange 0 2 2 c0022 60 10 = true := by decide +kernel
theorem actual0022at70 : fitRange 0 2 2 c0022 70 10 = true := by decide +kernel
theorem actual0022at80 : fitRange 0 2 2 c0022 80 10 = true := by decide +kernel
theorem actual0022at90 : fitRange 0 2 2 c0022 90 10 = true := by decide +kernel
theorem actual0022at100 : fitRange 0 2 2 c0022 100 10 = true := by decide +kernel
theorem actual0022at110 : fitRange 0 2 2 c0022 110 10 = true := by decide +kernel
theorem actual0022at120 : fitRange 0 2 2 c0022 120 10 = true := by decide +kernel
theorem actual0022at130 : fitRange 0 2 2 c0022 130 10 = true := by decide +kernel
theorem actual0022at140 : fitRange 0 2 2 c0022 140 10 = true := by decide +kernel
theorem actual0022at150 : fitRange 0 2 2 c0022 150 10 = true := by decide +kernel
theorem actual0022at160 : fitRange 0 2 2 c0022 160 10 = true := by decide +kernel
theorem actual0022at170 : fitRange 0 2 2 c0022 170 10 = true := by decide +kernel
theorem actual0022at180 : fitRange 0 2 2 c0022 180 10 = true := by decide +kernel
theorem actual0022at190 : fitRange 0 2 2 c0022 190 10 = true := by decide +kernel
theorem actual0022at200 : fitRange 0 2 2 c0022 200 10 = true := by decide +kernel
theorem actual0022at210 : fitRange 0 2 2 c0022 210 10 = true := by decide +kernel
theorem actual0022at220 : fitRange 0 2 2 c0022 220 10 = true := by decide +kernel
theorem actual0022at230 : fitRange 0 2 2 c0022 230 10 = true := by decide +kernel
theorem actual0022at240 : fitRange 0 2 2 c0022 240 10 = true := by decide +kernel
theorem actual0022at250 : fitRange 0 2 2 c0022 250 10 = true := by decide +kernel
theorem actual0022at260 : fitRange 0 2 2 c0022 260 10 = true := by decide +kernel
theorem actual0022at270 : fitRange 0 2 2 c0022 270 6 = true := by decide +kernel

theorem fitted0022 : Fitted 0 2 2 c0022 := by
  have h : central 0 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0022at0 (fit_append (x:=10) (y:=10) actual0022at10 actual0022at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0022at30 actual0022at40) (fit_append (x:=10) (y:=10) actual0022at50 actual0022at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0022at70 (fit_append (x:=10) (y:=10) actual0022at80 actual0022at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0022at100 actual0022at110) (fit_append (x:=10) (y:=10) actual0022at120 actual0022at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0022at140 (fit_append (x:=10) (y:=10) actual0022at150 actual0022at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0022at170 actual0022at180) (fit_append (x:=10) (y:=10) actual0022at190 actual0022at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0022at210 (fit_append (x:=10) (y:=10) actual0022at220 actual0022at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0022at240 actual0022at250) (fit_append (x:=10) (y:=6) actual0022at260 actual0022at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0022
