import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0710

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0710at0 : fitRange 7 1 0 c0710 0 10 = true := by decide +kernel
theorem actual0710at10 : fitRange 7 1 0 c0710 10 10 = true := by decide +kernel
theorem actual0710at20 : fitRange 7 1 0 c0710 20 10 = true := by decide +kernel
theorem actual0710at30 : fitRange 7 1 0 c0710 30 10 = true := by decide +kernel
theorem actual0710at40 : fitRange 7 1 0 c0710 40 10 = true := by decide +kernel
theorem actual0710at50 : fitRange 7 1 0 c0710 50 10 = true := by decide +kernel
theorem actual0710at60 : fitRange 7 1 0 c0710 60 10 = true := by decide +kernel
theorem actual0710at70 : fitRange 7 1 0 c0710 70 10 = true := by decide +kernel
theorem actual0710at80 : fitRange 7 1 0 c0710 80 10 = true := by decide +kernel
theorem actual0710at90 : fitRange 7 1 0 c0710 90 10 = true := by decide +kernel
theorem actual0710at100 : fitRange 7 1 0 c0710 100 10 = true := by decide +kernel
theorem actual0710at110 : fitRange 7 1 0 c0710 110 10 = true := by decide +kernel
theorem actual0710at120 : fitRange 7 1 0 c0710 120 10 = true := by decide +kernel
theorem actual0710at130 : fitRange 7 1 0 c0710 130 10 = true := by decide +kernel
theorem actual0710at140 : fitRange 7 1 0 c0710 140 10 = true := by decide +kernel
theorem actual0710at150 : fitRange 7 1 0 c0710 150 10 = true := by decide +kernel
theorem actual0710at160 : fitRange 7 1 0 c0710 160 10 = true := by decide +kernel
theorem actual0710at170 : fitRange 7 1 0 c0710 170 10 = true := by decide +kernel
theorem actual0710at180 : fitRange 7 1 0 c0710 180 10 = true := by decide +kernel
theorem actual0710at190 : fitRange 7 1 0 c0710 190 10 = true := by decide +kernel
theorem actual0710at200 : fitRange 7 1 0 c0710 200 10 = true := by decide +kernel
theorem actual0710at210 : fitRange 7 1 0 c0710 210 10 = true := by decide +kernel
theorem actual0710at220 : fitRange 7 1 0 c0710 220 10 = true := by decide +kernel
theorem actual0710at230 : fitRange 7 1 0 c0710 230 10 = true := by decide +kernel
theorem actual0710at240 : fitRange 7 1 0 c0710 240 10 = true := by decide +kernel
theorem actual0710at250 : fitRange 7 1 0 c0710 250 10 = true := by decide +kernel
theorem actual0710at260 : fitRange 7 1 0 c0710 260 10 = true := by decide +kernel
theorem actual0710at270 : fitRange 7 1 0 c0710 270 10 = true := by decide +kernel
theorem actual0710at280 : fitRange 7 1 0 c0710 280 10 = true := by decide +kernel
theorem actual0710at290 : fitRange 7 1 0 c0710 290 10 = true := by decide +kernel
theorem actual0710at300 : fitRange 7 1 0 c0710 300 4 = true := by decide +kernel

theorem fitted0710 : Fitted 7 1 0 c0710 := by
  have h : central 7 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0710at0 (fit_append (x:=10) (y:=10) actual0710at10 actual0710at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0710at30 actual0710at40) (fit_append (x:=10) (y:=10) actual0710at50 actual0710at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0710at70 actual0710at80) (fit_append (x:=10) (y:=10) actual0710at90 actual0710at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0710at110 actual0710at120) (fit_append (x:=10) (y:=10) actual0710at130 actual0710at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0710at150 actual0710at160) (fit_append (x:=10) (y:=10) actual0710at170 actual0710at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0710at190 actual0710at200) (fit_append (x:=10) (y:=10) actual0710at210 actual0710at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0710at230 actual0710at240) (fit_append (x:=10) (y:=10) actual0710at250 actual0710at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0710at270 actual0710at280) (fit_append (x:=10) (y:=4) actual0710at290 actual0710at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0710
