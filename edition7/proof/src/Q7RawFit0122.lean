import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0122

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0122at0 : fitRange 1 2 2 c0122 0 10 = true := by decide +kernel
theorem actual0122at10 : fitRange 1 2 2 c0122 10 10 = true := by decide +kernel
theorem actual0122at20 : fitRange 1 2 2 c0122 20 10 = true := by decide +kernel
theorem actual0122at30 : fitRange 1 2 2 c0122 30 10 = true := by decide +kernel
theorem actual0122at40 : fitRange 1 2 2 c0122 40 10 = true := by decide +kernel
theorem actual0122at50 : fitRange 1 2 2 c0122 50 10 = true := by decide +kernel
theorem actual0122at60 : fitRange 1 2 2 c0122 60 10 = true := by decide +kernel
theorem actual0122at70 : fitRange 1 2 2 c0122 70 10 = true := by decide +kernel
theorem actual0122at80 : fitRange 1 2 2 c0122 80 10 = true := by decide +kernel
theorem actual0122at90 : fitRange 1 2 2 c0122 90 10 = true := by decide +kernel
theorem actual0122at100 : fitRange 1 2 2 c0122 100 10 = true := by decide +kernel
theorem actual0122at110 : fitRange 1 2 2 c0122 110 10 = true := by decide +kernel
theorem actual0122at120 : fitRange 1 2 2 c0122 120 10 = true := by decide +kernel
theorem actual0122at130 : fitRange 1 2 2 c0122 130 10 = true := by decide +kernel
theorem actual0122at140 : fitRange 1 2 2 c0122 140 10 = true := by decide +kernel
theorem actual0122at150 : fitRange 1 2 2 c0122 150 10 = true := by decide +kernel
theorem actual0122at160 : fitRange 1 2 2 c0122 160 10 = true := by decide +kernel
theorem actual0122at170 : fitRange 1 2 2 c0122 170 10 = true := by decide +kernel
theorem actual0122at180 : fitRange 1 2 2 c0122 180 10 = true := by decide +kernel
theorem actual0122at190 : fitRange 1 2 2 c0122 190 10 = true := by decide +kernel
theorem actual0122at200 : fitRange 1 2 2 c0122 200 10 = true := by decide +kernel
theorem actual0122at210 : fitRange 1 2 2 c0122 210 10 = true := by decide +kernel
theorem actual0122at220 : fitRange 1 2 2 c0122 220 10 = true := by decide +kernel
theorem actual0122at230 : fitRange 1 2 2 c0122 230 10 = true := by decide +kernel
theorem actual0122at240 : fitRange 1 2 2 c0122 240 10 = true := by decide +kernel
theorem actual0122at250 : fitRange 1 2 2 c0122 250 10 = true := by decide +kernel
theorem actual0122at260 : fitRange 1 2 2 c0122 260 10 = true := by decide +kernel
theorem actual0122at270 : fitRange 1 2 2 c0122 270 10 = true := by decide +kernel

theorem fitted0122 : Fitted 1 2 2 c0122 := by
  have h : central 1 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0122at0 (fit_append (x:=10) (y:=10) actual0122at10 actual0122at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0122at30 actual0122at40) (fit_append (x:=10) (y:=10) actual0122at50 actual0122at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0122at70 (fit_append (x:=10) (y:=10) actual0122at80 actual0122at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0122at100 actual0122at110) (fit_append (x:=10) (y:=10) actual0122at120 actual0122at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0122at140 (fit_append (x:=10) (y:=10) actual0122at150 actual0122at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0122at170 actual0122at180) (fit_append (x:=10) (y:=10) actual0122at190 actual0122at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0122at210 (fit_append (x:=10) (y:=10) actual0122at220 actual0122at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0122at240 actual0122at250) (fit_append (x:=10) (y:=10) actual0122at260 actual0122at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0122
