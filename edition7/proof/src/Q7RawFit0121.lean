import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0121

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0121at0 : fitRange 1 2 1 c0121 0 10 = true := by decide +kernel
theorem actual0121at10 : fitRange 1 2 1 c0121 10 10 = true := by decide +kernel
theorem actual0121at20 : fitRange 1 2 1 c0121 20 10 = true := by decide +kernel
theorem actual0121at30 : fitRange 1 2 1 c0121 30 10 = true := by decide +kernel
theorem actual0121at40 : fitRange 1 2 1 c0121 40 10 = true := by decide +kernel
theorem actual0121at50 : fitRange 1 2 1 c0121 50 10 = true := by decide +kernel
theorem actual0121at60 : fitRange 1 2 1 c0121 60 10 = true := by decide +kernel
theorem actual0121at70 : fitRange 1 2 1 c0121 70 10 = true := by decide +kernel
theorem actual0121at80 : fitRange 1 2 1 c0121 80 10 = true := by decide +kernel
theorem actual0121at90 : fitRange 1 2 1 c0121 90 10 = true := by decide +kernel
theorem actual0121at100 : fitRange 1 2 1 c0121 100 10 = true := by decide +kernel
theorem actual0121at110 : fitRange 1 2 1 c0121 110 10 = true := by decide +kernel
theorem actual0121at120 : fitRange 1 2 1 c0121 120 10 = true := by decide +kernel
theorem actual0121at130 : fitRange 1 2 1 c0121 130 10 = true := by decide +kernel
theorem actual0121at140 : fitRange 1 2 1 c0121 140 10 = true := by decide +kernel
theorem actual0121at150 : fitRange 1 2 1 c0121 150 10 = true := by decide +kernel
theorem actual0121at160 : fitRange 1 2 1 c0121 160 10 = true := by decide +kernel
theorem actual0121at170 : fitRange 1 2 1 c0121 170 10 = true := by decide +kernel
theorem actual0121at180 : fitRange 1 2 1 c0121 180 10 = true := by decide +kernel
theorem actual0121at190 : fitRange 1 2 1 c0121 190 10 = true := by decide +kernel
theorem actual0121at200 : fitRange 1 2 1 c0121 200 10 = true := by decide +kernel
theorem actual0121at210 : fitRange 1 2 1 c0121 210 10 = true := by decide +kernel
theorem actual0121at220 : fitRange 1 2 1 c0121 220 10 = true := by decide +kernel
theorem actual0121at230 : fitRange 1 2 1 c0121 230 10 = true := by decide +kernel
theorem actual0121at240 : fitRange 1 2 1 c0121 240 10 = true := by decide +kernel
theorem actual0121at250 : fitRange 1 2 1 c0121 250 10 = true := by decide +kernel
theorem actual0121at260 : fitRange 1 2 1 c0121 260 10 = true := by decide +kernel
theorem actual0121at270 : fitRange 1 2 1 c0121 270 10 = true := by decide +kernel

theorem fitted0121 : Fitted 1 2 1 c0121 := by
  have h : central 1 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0121at0 (fit_append (x:=10) (y:=10) actual0121at10 actual0121at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0121at30 actual0121at40) (fit_append (x:=10) (y:=10) actual0121at50 actual0121at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0121at70 (fit_append (x:=10) (y:=10) actual0121at80 actual0121at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0121at100 actual0121at110) (fit_append (x:=10) (y:=10) actual0121at120 actual0121at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0121at140 (fit_append (x:=10) (y:=10) actual0121at150 actual0121at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0121at170 actual0121at180) (fit_append (x:=10) (y:=10) actual0121at190 actual0121at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0121at210 (fit_append (x:=10) (y:=10) actual0121at220 actual0121at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0121at240 actual0121at250) (fit_append (x:=10) (y:=10) actual0121at260 actual0121at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0121
