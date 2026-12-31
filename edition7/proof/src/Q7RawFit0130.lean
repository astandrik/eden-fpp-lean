import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0130

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0130at0 : fitRange 1 3 0 c0130 0 10 = true := by decide +kernel
theorem actual0130at10 : fitRange 1 3 0 c0130 10 10 = true := by decide +kernel
theorem actual0130at20 : fitRange 1 3 0 c0130 20 10 = true := by decide +kernel
theorem actual0130at30 : fitRange 1 3 0 c0130 30 10 = true := by decide +kernel
theorem actual0130at40 : fitRange 1 3 0 c0130 40 10 = true := by decide +kernel
theorem actual0130at50 : fitRange 1 3 0 c0130 50 10 = true := by decide +kernel
theorem actual0130at60 : fitRange 1 3 0 c0130 60 10 = true := by decide +kernel
theorem actual0130at70 : fitRange 1 3 0 c0130 70 10 = true := by decide +kernel
theorem actual0130at80 : fitRange 1 3 0 c0130 80 10 = true := by decide +kernel
theorem actual0130at90 : fitRange 1 3 0 c0130 90 10 = true := by decide +kernel
theorem actual0130at100 : fitRange 1 3 0 c0130 100 10 = true := by decide +kernel
theorem actual0130at110 : fitRange 1 3 0 c0130 110 10 = true := by decide +kernel
theorem actual0130at120 : fitRange 1 3 0 c0130 120 10 = true := by decide +kernel
theorem actual0130at130 : fitRange 1 3 0 c0130 130 10 = true := by decide +kernel
theorem actual0130at140 : fitRange 1 3 0 c0130 140 10 = true := by decide +kernel
theorem actual0130at150 : fitRange 1 3 0 c0130 150 10 = true := by decide +kernel
theorem actual0130at160 : fitRange 1 3 0 c0130 160 10 = true := by decide +kernel
theorem actual0130at170 : fitRange 1 3 0 c0130 170 10 = true := by decide +kernel
theorem actual0130at180 : fitRange 1 3 0 c0130 180 10 = true := by decide +kernel
theorem actual0130at190 : fitRange 1 3 0 c0130 190 10 = true := by decide +kernel
theorem actual0130at200 : fitRange 1 3 0 c0130 200 10 = true := by decide +kernel
theorem actual0130at210 : fitRange 1 3 0 c0130 210 10 = true := by decide +kernel
theorem actual0130at220 : fitRange 1 3 0 c0130 220 10 = true := by decide +kernel
theorem actual0130at230 : fitRange 1 3 0 c0130 230 10 = true := by decide +kernel
theorem actual0130at240 : fitRange 1 3 0 c0130 240 10 = true := by decide +kernel
theorem actual0130at250 : fitRange 1 3 0 c0130 250 10 = true := by decide +kernel
theorem actual0130at260 : fitRange 1 3 0 c0130 260 10 = true := by decide +kernel
theorem actual0130at270 : fitRange 1 3 0 c0130 270 10 = true := by decide +kernel

theorem fitted0130 : Fitted 1 3 0 c0130 := by
  have h : central 1 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0130at0 (fit_append (x:=10) (y:=10) actual0130at10 actual0130at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0130at30 actual0130at40) (fit_append (x:=10) (y:=10) actual0130at50 actual0130at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0130at70 (fit_append (x:=10) (y:=10) actual0130at80 actual0130at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0130at100 actual0130at110) (fit_append (x:=10) (y:=10) actual0130at120 actual0130at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0130at140 (fit_append (x:=10) (y:=10) actual0130at150 actual0130at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0130at170 actual0130at180) (fit_append (x:=10) (y:=10) actual0130at190 actual0130at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0130at210 (fit_append (x:=10) (y:=10) actual0130at220 actual0130at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0130at240 actual0130at250) (fit_append (x:=10) (y:=10) actual0130at260 actual0130at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0130
