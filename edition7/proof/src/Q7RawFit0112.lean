import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0112

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0112at0 : fitRange 1 1 2 c0112 0 10 = true := by decide +kernel
theorem actual0112at10 : fitRange 1 1 2 c0112 10 10 = true := by decide +kernel
theorem actual0112at20 : fitRange 1 1 2 c0112 20 10 = true := by decide +kernel
theorem actual0112at30 : fitRange 1 1 2 c0112 30 10 = true := by decide +kernel
theorem actual0112at40 : fitRange 1 1 2 c0112 40 10 = true := by decide +kernel
theorem actual0112at50 : fitRange 1 1 2 c0112 50 10 = true := by decide +kernel
theorem actual0112at60 : fitRange 1 1 2 c0112 60 10 = true := by decide +kernel
theorem actual0112at70 : fitRange 1 1 2 c0112 70 10 = true := by decide +kernel
theorem actual0112at80 : fitRange 1 1 2 c0112 80 10 = true := by decide +kernel
theorem actual0112at90 : fitRange 1 1 2 c0112 90 10 = true := by decide +kernel
theorem actual0112at100 : fitRange 1 1 2 c0112 100 10 = true := by decide +kernel
theorem actual0112at110 : fitRange 1 1 2 c0112 110 10 = true := by decide +kernel
theorem actual0112at120 : fitRange 1 1 2 c0112 120 10 = true := by decide +kernel
theorem actual0112at130 : fitRange 1 1 2 c0112 130 10 = true := by decide +kernel
theorem actual0112at140 : fitRange 1 1 2 c0112 140 10 = true := by decide +kernel
theorem actual0112at150 : fitRange 1 1 2 c0112 150 10 = true := by decide +kernel
theorem actual0112at160 : fitRange 1 1 2 c0112 160 10 = true := by decide +kernel
theorem actual0112at170 : fitRange 1 1 2 c0112 170 10 = true := by decide +kernel
theorem actual0112at180 : fitRange 1 1 2 c0112 180 10 = true := by decide +kernel
theorem actual0112at190 : fitRange 1 1 2 c0112 190 10 = true := by decide +kernel
theorem actual0112at200 : fitRange 1 1 2 c0112 200 10 = true := by decide +kernel
theorem actual0112at210 : fitRange 1 1 2 c0112 210 10 = true := by decide +kernel
theorem actual0112at220 : fitRange 1 1 2 c0112 220 10 = true := by decide +kernel
theorem actual0112at230 : fitRange 1 1 2 c0112 230 10 = true := by decide +kernel
theorem actual0112at240 : fitRange 1 1 2 c0112 240 10 = true := by decide +kernel
theorem actual0112at250 : fitRange 1 1 2 c0112 250 10 = true := by decide +kernel
theorem actual0112at260 : fitRange 1 1 2 c0112 260 10 = true := by decide +kernel
theorem actual0112at270 : fitRange 1 1 2 c0112 270 10 = true := by decide +kernel

theorem fitted0112 : Fitted 1 1 2 c0112 := by
  have h : central 1 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0112at0 (fit_append (x:=10) (y:=10) actual0112at10 actual0112at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0112at30 actual0112at40) (fit_append (x:=10) (y:=10) actual0112at50 actual0112at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0112at70 (fit_append (x:=10) (y:=10) actual0112at80 actual0112at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0112at100 actual0112at110) (fit_append (x:=10) (y:=10) actual0112at120 actual0112at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0112at140 (fit_append (x:=10) (y:=10) actual0112at150 actual0112at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0112at170 actual0112at180) (fit_append (x:=10) (y:=10) actual0112at190 actual0112at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0112at210 (fit_append (x:=10) (y:=10) actual0112at220 actual0112at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0112at240 actual0112at250) (fit_append (x:=10) (y:=10) actual0112at260 actual0112at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0112
