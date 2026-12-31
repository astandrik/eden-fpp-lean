import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0131

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0131at0 : fitRange 1 3 1 c0131 0 10 = true := by decide +kernel
theorem actual0131at10 : fitRange 1 3 1 c0131 10 10 = true := by decide +kernel
theorem actual0131at20 : fitRange 1 3 1 c0131 20 10 = true := by decide +kernel
theorem actual0131at30 : fitRange 1 3 1 c0131 30 10 = true := by decide +kernel
theorem actual0131at40 : fitRange 1 3 1 c0131 40 10 = true := by decide +kernel
theorem actual0131at50 : fitRange 1 3 1 c0131 50 10 = true := by decide +kernel
theorem actual0131at60 : fitRange 1 3 1 c0131 60 10 = true := by decide +kernel
theorem actual0131at70 : fitRange 1 3 1 c0131 70 10 = true := by decide +kernel
theorem actual0131at80 : fitRange 1 3 1 c0131 80 10 = true := by decide +kernel
theorem actual0131at90 : fitRange 1 3 1 c0131 90 10 = true := by decide +kernel
theorem actual0131at100 : fitRange 1 3 1 c0131 100 10 = true := by decide +kernel
theorem actual0131at110 : fitRange 1 3 1 c0131 110 10 = true := by decide +kernel
theorem actual0131at120 : fitRange 1 3 1 c0131 120 10 = true := by decide +kernel
theorem actual0131at130 : fitRange 1 3 1 c0131 130 10 = true := by decide +kernel
theorem actual0131at140 : fitRange 1 3 1 c0131 140 10 = true := by decide +kernel
theorem actual0131at150 : fitRange 1 3 1 c0131 150 10 = true := by decide +kernel
theorem actual0131at160 : fitRange 1 3 1 c0131 160 10 = true := by decide +kernel
theorem actual0131at170 : fitRange 1 3 1 c0131 170 10 = true := by decide +kernel
theorem actual0131at180 : fitRange 1 3 1 c0131 180 10 = true := by decide +kernel
theorem actual0131at190 : fitRange 1 3 1 c0131 190 10 = true := by decide +kernel
theorem actual0131at200 : fitRange 1 3 1 c0131 200 10 = true := by decide +kernel
theorem actual0131at210 : fitRange 1 3 1 c0131 210 10 = true := by decide +kernel
theorem actual0131at220 : fitRange 1 3 1 c0131 220 10 = true := by decide +kernel
theorem actual0131at230 : fitRange 1 3 1 c0131 230 10 = true := by decide +kernel
theorem actual0131at240 : fitRange 1 3 1 c0131 240 10 = true := by decide +kernel
theorem actual0131at250 : fitRange 1 3 1 c0131 250 10 = true := by decide +kernel
theorem actual0131at260 : fitRange 1 3 1 c0131 260 10 = true := by decide +kernel
theorem actual0131at270 : fitRange 1 3 1 c0131 270 10 = true := by decide +kernel

theorem fitted0131 : Fitted 1 3 1 c0131 := by
  have h : central 1 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0131at0 (fit_append (x:=10) (y:=10) actual0131at10 actual0131at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0131at30 actual0131at40) (fit_append (x:=10) (y:=10) actual0131at50 actual0131at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0131at70 (fit_append (x:=10) (y:=10) actual0131at80 actual0131at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0131at100 actual0131at110) (fit_append (x:=10) (y:=10) actual0131at120 actual0131at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0131at140 (fit_append (x:=10) (y:=10) actual0131at150 actual0131at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0131at170 actual0131at180) (fit_append (x:=10) (y:=10) actual0131at190 actual0131at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0131at210 (fit_append (x:=10) (y:=10) actual0131at220 actual0131at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0131at240 actual0131at250) (fit_append (x:=10) (y:=10) actual0131at260 actual0131at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0131
