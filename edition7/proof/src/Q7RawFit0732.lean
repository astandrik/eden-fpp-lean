import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0732

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0732at0 : fitRange 7 3 2 c0732 0 10 = true := by decide +kernel
theorem actual0732at10 : fitRange 7 3 2 c0732 10 10 = true := by decide +kernel
theorem actual0732at20 : fitRange 7 3 2 c0732 20 10 = true := by decide +kernel
theorem actual0732at30 : fitRange 7 3 2 c0732 30 10 = true := by decide +kernel
theorem actual0732at40 : fitRange 7 3 2 c0732 40 10 = true := by decide +kernel
theorem actual0732at50 : fitRange 7 3 2 c0732 50 10 = true := by decide +kernel
theorem actual0732at60 : fitRange 7 3 2 c0732 60 10 = true := by decide +kernel
theorem actual0732at70 : fitRange 7 3 2 c0732 70 10 = true := by decide +kernel
theorem actual0732at80 : fitRange 7 3 2 c0732 80 10 = true := by decide +kernel
theorem actual0732at90 : fitRange 7 3 2 c0732 90 10 = true := by decide +kernel
theorem actual0732at100 : fitRange 7 3 2 c0732 100 10 = true := by decide +kernel
theorem actual0732at110 : fitRange 7 3 2 c0732 110 10 = true := by decide +kernel
theorem actual0732at120 : fitRange 7 3 2 c0732 120 10 = true := by decide +kernel
theorem actual0732at130 : fitRange 7 3 2 c0732 130 10 = true := by decide +kernel
theorem actual0732at140 : fitRange 7 3 2 c0732 140 10 = true := by decide +kernel
theorem actual0732at150 : fitRange 7 3 2 c0732 150 10 = true := by decide +kernel
theorem actual0732at160 : fitRange 7 3 2 c0732 160 10 = true := by decide +kernel
theorem actual0732at170 : fitRange 7 3 2 c0732 170 10 = true := by decide +kernel
theorem actual0732at180 : fitRange 7 3 2 c0732 180 10 = true := by decide +kernel
theorem actual0732at190 : fitRange 7 3 2 c0732 190 10 = true := by decide +kernel
theorem actual0732at200 : fitRange 7 3 2 c0732 200 10 = true := by decide +kernel
theorem actual0732at210 : fitRange 7 3 2 c0732 210 10 = true := by decide +kernel
theorem actual0732at220 : fitRange 7 3 2 c0732 220 10 = true := by decide +kernel
theorem actual0732at230 : fitRange 7 3 2 c0732 230 10 = true := by decide +kernel
theorem actual0732at240 : fitRange 7 3 2 c0732 240 10 = true := by decide +kernel
theorem actual0732at250 : fitRange 7 3 2 c0732 250 10 = true := by decide +kernel
theorem actual0732at260 : fitRange 7 3 2 c0732 260 10 = true := by decide +kernel
theorem actual0732at270 : fitRange 7 3 2 c0732 270 10 = true := by decide +kernel
theorem actual0732at280 : fitRange 7 3 2 c0732 280 10 = true := by decide +kernel
theorem actual0732at290 : fitRange 7 3 2 c0732 290 10 = true := by decide +kernel
theorem actual0732at300 : fitRange 7 3 2 c0732 300 4 = true := by decide +kernel

theorem fitted0732 : Fitted 7 3 2 c0732 := by
  have h : central 7 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0732at0 (fit_append (x:=10) (y:=10) actual0732at10 actual0732at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0732at30 actual0732at40) (fit_append (x:=10) (y:=10) actual0732at50 actual0732at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0732at70 actual0732at80) (fit_append (x:=10) (y:=10) actual0732at90 actual0732at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0732at110 actual0732at120) (fit_append (x:=10) (y:=10) actual0732at130 actual0732at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0732at150 actual0732at160) (fit_append (x:=10) (y:=10) actual0732at170 actual0732at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0732at190 actual0732at200) (fit_append (x:=10) (y:=10) actual0732at210 actual0732at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0732at230 actual0732at240) (fit_append (x:=10) (y:=10) actual0732at250 actual0732at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0732at270 actual0732at280) (fit_append (x:=10) (y:=4) actual0732at290 actual0732at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0732
