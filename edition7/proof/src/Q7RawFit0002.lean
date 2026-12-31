import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0002

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0002at0 : fitRange 0 0 2 c0002 0 10 = true := by decide +kernel
theorem actual0002at10 : fitRange 0 0 2 c0002 10 10 = true := by decide +kernel
theorem actual0002at20 : fitRange 0 0 2 c0002 20 10 = true := by decide +kernel
theorem actual0002at30 : fitRange 0 0 2 c0002 30 10 = true := by decide +kernel
theorem actual0002at40 : fitRange 0 0 2 c0002 40 10 = true := by decide +kernel
theorem actual0002at50 : fitRange 0 0 2 c0002 50 10 = true := by decide +kernel
theorem actual0002at60 : fitRange 0 0 2 c0002 60 10 = true := by decide +kernel
theorem actual0002at70 : fitRange 0 0 2 c0002 70 10 = true := by decide +kernel
theorem actual0002at80 : fitRange 0 0 2 c0002 80 10 = true := by decide +kernel
theorem actual0002at90 : fitRange 0 0 2 c0002 90 10 = true := by decide +kernel
theorem actual0002at100 : fitRange 0 0 2 c0002 100 10 = true := by decide +kernel
theorem actual0002at110 : fitRange 0 0 2 c0002 110 10 = true := by decide +kernel
theorem actual0002at120 : fitRange 0 0 2 c0002 120 10 = true := by decide +kernel
theorem actual0002at130 : fitRange 0 0 2 c0002 130 10 = true := by decide +kernel
theorem actual0002at140 : fitRange 0 0 2 c0002 140 10 = true := by decide +kernel
theorem actual0002at150 : fitRange 0 0 2 c0002 150 10 = true := by decide +kernel
theorem actual0002at160 : fitRange 0 0 2 c0002 160 10 = true := by decide +kernel
theorem actual0002at170 : fitRange 0 0 2 c0002 170 10 = true := by decide +kernel
theorem actual0002at180 : fitRange 0 0 2 c0002 180 10 = true := by decide +kernel
theorem actual0002at190 : fitRange 0 0 2 c0002 190 10 = true := by decide +kernel
theorem actual0002at200 : fitRange 0 0 2 c0002 200 10 = true := by decide +kernel
theorem actual0002at210 : fitRange 0 0 2 c0002 210 10 = true := by decide +kernel
theorem actual0002at220 : fitRange 0 0 2 c0002 220 10 = true := by decide +kernel
theorem actual0002at230 : fitRange 0 0 2 c0002 230 10 = true := by decide +kernel
theorem actual0002at240 : fitRange 0 0 2 c0002 240 10 = true := by decide +kernel
theorem actual0002at250 : fitRange 0 0 2 c0002 250 10 = true := by decide +kernel
theorem actual0002at260 : fitRange 0 0 2 c0002 260 10 = true := by decide +kernel
theorem actual0002at270 : fitRange 0 0 2 c0002 270 6 = true := by decide +kernel

theorem fitted0002 : Fitted 0 0 2 c0002 := by
  have h : central 0 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0002at0 (fit_append (x:=10) (y:=10) actual0002at10 actual0002at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0002at30 actual0002at40) (fit_append (x:=10) (y:=10) actual0002at50 actual0002at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0002at70 (fit_append (x:=10) (y:=10) actual0002at80 actual0002at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0002at100 actual0002at110) (fit_append (x:=10) (y:=10) actual0002at120 actual0002at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0002at140 (fit_append (x:=10) (y:=10) actual0002at150 actual0002at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0002at170 actual0002at180) (fit_append (x:=10) (y:=10) actual0002at190 actual0002at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0002at210 (fit_append (x:=10) (y:=10) actual0002at220 actual0002at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0002at240 actual0002at250) (fit_append (x:=10) (y:=6) actual0002at260 actual0002at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0002
