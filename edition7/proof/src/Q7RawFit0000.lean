import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0000

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0000at0 : fitRange 0 0 0 c0000 0 10 = true := by decide +kernel
theorem actual0000at10 : fitRange 0 0 0 c0000 10 10 = true := by decide +kernel
theorem actual0000at20 : fitRange 0 0 0 c0000 20 10 = true := by decide +kernel
theorem actual0000at30 : fitRange 0 0 0 c0000 30 10 = true := by decide +kernel
theorem actual0000at40 : fitRange 0 0 0 c0000 40 10 = true := by decide +kernel
theorem actual0000at50 : fitRange 0 0 0 c0000 50 10 = true := by decide +kernel
theorem actual0000at60 : fitRange 0 0 0 c0000 60 10 = true := by decide +kernel
theorem actual0000at70 : fitRange 0 0 0 c0000 70 10 = true := by decide +kernel
theorem actual0000at80 : fitRange 0 0 0 c0000 80 10 = true := by decide +kernel
theorem actual0000at90 : fitRange 0 0 0 c0000 90 10 = true := by decide +kernel
theorem actual0000at100 : fitRange 0 0 0 c0000 100 10 = true := by decide +kernel
theorem actual0000at110 : fitRange 0 0 0 c0000 110 10 = true := by decide +kernel
theorem actual0000at120 : fitRange 0 0 0 c0000 120 10 = true := by decide +kernel
theorem actual0000at130 : fitRange 0 0 0 c0000 130 10 = true := by decide +kernel
theorem actual0000at140 : fitRange 0 0 0 c0000 140 10 = true := by decide +kernel
theorem actual0000at150 : fitRange 0 0 0 c0000 150 10 = true := by decide +kernel
theorem actual0000at160 : fitRange 0 0 0 c0000 160 10 = true := by decide +kernel
theorem actual0000at170 : fitRange 0 0 0 c0000 170 10 = true := by decide +kernel
theorem actual0000at180 : fitRange 0 0 0 c0000 180 10 = true := by decide +kernel
theorem actual0000at190 : fitRange 0 0 0 c0000 190 10 = true := by decide +kernel
theorem actual0000at200 : fitRange 0 0 0 c0000 200 10 = true := by decide +kernel
theorem actual0000at210 : fitRange 0 0 0 c0000 210 10 = true := by decide +kernel
theorem actual0000at220 : fitRange 0 0 0 c0000 220 10 = true := by decide +kernel
theorem actual0000at230 : fitRange 0 0 0 c0000 230 10 = true := by decide +kernel
theorem actual0000at240 : fitRange 0 0 0 c0000 240 10 = true := by decide +kernel
theorem actual0000at250 : fitRange 0 0 0 c0000 250 10 = true := by decide +kernel
theorem actual0000at260 : fitRange 0 0 0 c0000 260 10 = true := by decide +kernel
theorem actual0000at270 : fitRange 0 0 0 c0000 270 6 = true := by decide +kernel

theorem fitted0000 : Fitted 0 0 0 c0000 := by
  have h : central 0 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0000at0 (fit_append (x:=10) (y:=10) actual0000at10 actual0000at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0000at30 actual0000at40) (fit_append (x:=10) (y:=10) actual0000at50 actual0000at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0000at70 (fit_append (x:=10) (y:=10) actual0000at80 actual0000at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0000at100 actual0000at110) (fit_append (x:=10) (y:=10) actual0000at120 actual0000at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0000at140 (fit_append (x:=10) (y:=10) actual0000at150 actual0000at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0000at170 actual0000at180) (fit_append (x:=10) (y:=10) actual0000at190 actual0000at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0000at210 (fit_append (x:=10) (y:=10) actual0000at220 actual0000at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0000at240 actual0000at250) (fit_append (x:=10) (y:=6) actual0000at260 actual0000at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0000
