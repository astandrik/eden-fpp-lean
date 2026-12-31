import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0102

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0102at0 : fitRange 1 0 2 c0102 0 10 = true := by decide +kernel
theorem actual0102at10 : fitRange 1 0 2 c0102 10 10 = true := by decide +kernel
theorem actual0102at20 : fitRange 1 0 2 c0102 20 10 = true := by decide +kernel
theorem actual0102at30 : fitRange 1 0 2 c0102 30 10 = true := by decide +kernel
theorem actual0102at40 : fitRange 1 0 2 c0102 40 10 = true := by decide +kernel
theorem actual0102at50 : fitRange 1 0 2 c0102 50 10 = true := by decide +kernel
theorem actual0102at60 : fitRange 1 0 2 c0102 60 10 = true := by decide +kernel
theorem actual0102at70 : fitRange 1 0 2 c0102 70 10 = true := by decide +kernel
theorem actual0102at80 : fitRange 1 0 2 c0102 80 10 = true := by decide +kernel
theorem actual0102at90 : fitRange 1 0 2 c0102 90 10 = true := by decide +kernel
theorem actual0102at100 : fitRange 1 0 2 c0102 100 10 = true := by decide +kernel
theorem actual0102at110 : fitRange 1 0 2 c0102 110 10 = true := by decide +kernel
theorem actual0102at120 : fitRange 1 0 2 c0102 120 10 = true := by decide +kernel
theorem actual0102at130 : fitRange 1 0 2 c0102 130 10 = true := by decide +kernel
theorem actual0102at140 : fitRange 1 0 2 c0102 140 10 = true := by decide +kernel
theorem actual0102at150 : fitRange 1 0 2 c0102 150 10 = true := by decide +kernel
theorem actual0102at160 : fitRange 1 0 2 c0102 160 10 = true := by decide +kernel
theorem actual0102at170 : fitRange 1 0 2 c0102 170 10 = true := by decide +kernel
theorem actual0102at180 : fitRange 1 0 2 c0102 180 10 = true := by decide +kernel
theorem actual0102at190 : fitRange 1 0 2 c0102 190 10 = true := by decide +kernel
theorem actual0102at200 : fitRange 1 0 2 c0102 200 10 = true := by decide +kernel
theorem actual0102at210 : fitRange 1 0 2 c0102 210 10 = true := by decide +kernel
theorem actual0102at220 : fitRange 1 0 2 c0102 220 10 = true := by decide +kernel
theorem actual0102at230 : fitRange 1 0 2 c0102 230 10 = true := by decide +kernel
theorem actual0102at240 : fitRange 1 0 2 c0102 240 10 = true := by decide +kernel
theorem actual0102at250 : fitRange 1 0 2 c0102 250 10 = true := by decide +kernel
theorem actual0102at260 : fitRange 1 0 2 c0102 260 10 = true := by decide +kernel
theorem actual0102at270 : fitRange 1 0 2 c0102 270 10 = true := by decide +kernel

theorem fitted0102 : Fitted 1 0 2 c0102 := by
  have h : central 1 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0102at0 (fit_append (x:=10) (y:=10) actual0102at10 actual0102at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0102at30 actual0102at40) (fit_append (x:=10) (y:=10) actual0102at50 actual0102at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0102at70 (fit_append (x:=10) (y:=10) actual0102at80 actual0102at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0102at100 actual0102at110) (fit_append (x:=10) (y:=10) actual0102at120 actual0102at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0102at140 (fit_append (x:=10) (y:=10) actual0102at150 actual0102at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0102at170 actual0102at180) (fit_append (x:=10) (y:=10) actual0102at190 actual0102at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0102at210 (fit_append (x:=10) (y:=10) actual0102at220 actual0102at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0102at240 actual0102at250) (fit_append (x:=10) (y:=10) actual0102at260 actual0102at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0102
