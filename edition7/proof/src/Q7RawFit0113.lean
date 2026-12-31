import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0113

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0113at0 : fitRange 1 1 3 c0113 0 10 = true := by decide +kernel
theorem actual0113at10 : fitRange 1 1 3 c0113 10 10 = true := by decide +kernel
theorem actual0113at20 : fitRange 1 1 3 c0113 20 10 = true := by decide +kernel
theorem actual0113at30 : fitRange 1 1 3 c0113 30 10 = true := by decide +kernel
theorem actual0113at40 : fitRange 1 1 3 c0113 40 10 = true := by decide +kernel
theorem actual0113at50 : fitRange 1 1 3 c0113 50 10 = true := by decide +kernel
theorem actual0113at60 : fitRange 1 1 3 c0113 60 10 = true := by decide +kernel
theorem actual0113at70 : fitRange 1 1 3 c0113 70 10 = true := by decide +kernel
theorem actual0113at80 : fitRange 1 1 3 c0113 80 10 = true := by decide +kernel
theorem actual0113at90 : fitRange 1 1 3 c0113 90 10 = true := by decide +kernel
theorem actual0113at100 : fitRange 1 1 3 c0113 100 10 = true := by decide +kernel
theorem actual0113at110 : fitRange 1 1 3 c0113 110 10 = true := by decide +kernel
theorem actual0113at120 : fitRange 1 1 3 c0113 120 10 = true := by decide +kernel
theorem actual0113at130 : fitRange 1 1 3 c0113 130 10 = true := by decide +kernel
theorem actual0113at140 : fitRange 1 1 3 c0113 140 10 = true := by decide +kernel
theorem actual0113at150 : fitRange 1 1 3 c0113 150 10 = true := by decide +kernel
theorem actual0113at160 : fitRange 1 1 3 c0113 160 10 = true := by decide +kernel
theorem actual0113at170 : fitRange 1 1 3 c0113 170 10 = true := by decide +kernel
theorem actual0113at180 : fitRange 1 1 3 c0113 180 10 = true := by decide +kernel
theorem actual0113at190 : fitRange 1 1 3 c0113 190 10 = true := by decide +kernel
theorem actual0113at200 : fitRange 1 1 3 c0113 200 10 = true := by decide +kernel
theorem actual0113at210 : fitRange 1 1 3 c0113 210 10 = true := by decide +kernel
theorem actual0113at220 : fitRange 1 1 3 c0113 220 10 = true := by decide +kernel
theorem actual0113at230 : fitRange 1 1 3 c0113 230 10 = true := by decide +kernel
theorem actual0113at240 : fitRange 1 1 3 c0113 240 10 = true := by decide +kernel
theorem actual0113at250 : fitRange 1 1 3 c0113 250 10 = true := by decide +kernel
theorem actual0113at260 : fitRange 1 1 3 c0113 260 10 = true := by decide +kernel
theorem actual0113at270 : fitRange 1 1 3 c0113 270 10 = true := by decide +kernel

theorem fitted0113 : Fitted 1 1 3 c0113 := by
  have h : central 1 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0113at0 (fit_append (x:=10) (y:=10) actual0113at10 actual0113at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0113at30 actual0113at40) (fit_append (x:=10) (y:=10) actual0113at50 actual0113at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0113at70 (fit_append (x:=10) (y:=10) actual0113at80 actual0113at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0113at100 actual0113at110) (fit_append (x:=10) (y:=10) actual0113at120 actual0113at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0113at140 (fit_append (x:=10) (y:=10) actual0113at150 actual0113at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0113at170 actual0113at180) (fit_append (x:=10) (y:=10) actual0113at190 actual0113at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0113at210 (fit_append (x:=10) (y:=10) actual0113at220 actual0113at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0113at240 actual0113at250) (fit_append (x:=10) (y:=10) actual0113at260 actual0113at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0113
