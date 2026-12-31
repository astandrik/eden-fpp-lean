import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0103

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0103at0 : fitRange 1 0 3 c0103 0 10 = true := by decide +kernel
theorem actual0103at10 : fitRange 1 0 3 c0103 10 10 = true := by decide +kernel
theorem actual0103at20 : fitRange 1 0 3 c0103 20 10 = true := by decide +kernel
theorem actual0103at30 : fitRange 1 0 3 c0103 30 10 = true := by decide +kernel
theorem actual0103at40 : fitRange 1 0 3 c0103 40 10 = true := by decide +kernel
theorem actual0103at50 : fitRange 1 0 3 c0103 50 10 = true := by decide +kernel
theorem actual0103at60 : fitRange 1 0 3 c0103 60 10 = true := by decide +kernel
theorem actual0103at70 : fitRange 1 0 3 c0103 70 10 = true := by decide +kernel
theorem actual0103at80 : fitRange 1 0 3 c0103 80 10 = true := by decide +kernel
theorem actual0103at90 : fitRange 1 0 3 c0103 90 10 = true := by decide +kernel
theorem actual0103at100 : fitRange 1 0 3 c0103 100 10 = true := by decide +kernel
theorem actual0103at110 : fitRange 1 0 3 c0103 110 10 = true := by decide +kernel
theorem actual0103at120 : fitRange 1 0 3 c0103 120 10 = true := by decide +kernel
theorem actual0103at130 : fitRange 1 0 3 c0103 130 10 = true := by decide +kernel
theorem actual0103at140 : fitRange 1 0 3 c0103 140 10 = true := by decide +kernel
theorem actual0103at150 : fitRange 1 0 3 c0103 150 10 = true := by decide +kernel
theorem actual0103at160 : fitRange 1 0 3 c0103 160 10 = true := by decide +kernel
theorem actual0103at170 : fitRange 1 0 3 c0103 170 10 = true := by decide +kernel
theorem actual0103at180 : fitRange 1 0 3 c0103 180 10 = true := by decide +kernel
theorem actual0103at190 : fitRange 1 0 3 c0103 190 10 = true := by decide +kernel
theorem actual0103at200 : fitRange 1 0 3 c0103 200 10 = true := by decide +kernel
theorem actual0103at210 : fitRange 1 0 3 c0103 210 10 = true := by decide +kernel
theorem actual0103at220 : fitRange 1 0 3 c0103 220 10 = true := by decide +kernel
theorem actual0103at230 : fitRange 1 0 3 c0103 230 10 = true := by decide +kernel
theorem actual0103at240 : fitRange 1 0 3 c0103 240 10 = true := by decide +kernel
theorem actual0103at250 : fitRange 1 0 3 c0103 250 10 = true := by decide +kernel
theorem actual0103at260 : fitRange 1 0 3 c0103 260 10 = true := by decide +kernel
theorem actual0103at270 : fitRange 1 0 3 c0103 270 10 = true := by decide +kernel

theorem fitted0103 : Fitted 1 0 3 c0103 := by
  have h : central 1 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0103at0 (fit_append (x:=10) (y:=10) actual0103at10 actual0103at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0103at30 actual0103at40) (fit_append (x:=10) (y:=10) actual0103at50 actual0103at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0103at70 (fit_append (x:=10) (y:=10) actual0103at80 actual0103at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0103at100 actual0103at110) (fit_append (x:=10) (y:=10) actual0103at120 actual0103at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0103at140 (fit_append (x:=10) (y:=10) actual0103at150 actual0103at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0103at170 actual0103at180) (fit_append (x:=10) (y:=10) actual0103at190 actual0103at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0103at210 (fit_append (x:=10) (y:=10) actual0103at220 actual0103at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0103at240 actual0103at250) (fit_append (x:=10) (y:=10) actual0103at260 actual0103at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0103
