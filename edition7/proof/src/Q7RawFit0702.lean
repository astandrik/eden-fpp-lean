import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0702

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0702at0 : fitRange 7 0 2 c0702 0 10 = true := by decide +kernel
theorem actual0702at10 : fitRange 7 0 2 c0702 10 10 = true := by decide +kernel
theorem actual0702at20 : fitRange 7 0 2 c0702 20 10 = true := by decide +kernel
theorem actual0702at30 : fitRange 7 0 2 c0702 30 10 = true := by decide +kernel
theorem actual0702at40 : fitRange 7 0 2 c0702 40 10 = true := by decide +kernel
theorem actual0702at50 : fitRange 7 0 2 c0702 50 10 = true := by decide +kernel
theorem actual0702at60 : fitRange 7 0 2 c0702 60 10 = true := by decide +kernel
theorem actual0702at70 : fitRange 7 0 2 c0702 70 10 = true := by decide +kernel
theorem actual0702at80 : fitRange 7 0 2 c0702 80 10 = true := by decide +kernel
theorem actual0702at90 : fitRange 7 0 2 c0702 90 10 = true := by decide +kernel
theorem actual0702at100 : fitRange 7 0 2 c0702 100 10 = true := by decide +kernel
theorem actual0702at110 : fitRange 7 0 2 c0702 110 10 = true := by decide +kernel
theorem actual0702at120 : fitRange 7 0 2 c0702 120 10 = true := by decide +kernel
theorem actual0702at130 : fitRange 7 0 2 c0702 130 10 = true := by decide +kernel
theorem actual0702at140 : fitRange 7 0 2 c0702 140 10 = true := by decide +kernel
theorem actual0702at150 : fitRange 7 0 2 c0702 150 10 = true := by decide +kernel
theorem actual0702at160 : fitRange 7 0 2 c0702 160 10 = true := by decide +kernel
theorem actual0702at170 : fitRange 7 0 2 c0702 170 10 = true := by decide +kernel
theorem actual0702at180 : fitRange 7 0 2 c0702 180 10 = true := by decide +kernel
theorem actual0702at190 : fitRange 7 0 2 c0702 190 10 = true := by decide +kernel
theorem actual0702at200 : fitRange 7 0 2 c0702 200 10 = true := by decide +kernel
theorem actual0702at210 : fitRange 7 0 2 c0702 210 10 = true := by decide +kernel
theorem actual0702at220 : fitRange 7 0 2 c0702 220 10 = true := by decide +kernel
theorem actual0702at230 : fitRange 7 0 2 c0702 230 10 = true := by decide +kernel
theorem actual0702at240 : fitRange 7 0 2 c0702 240 10 = true := by decide +kernel
theorem actual0702at250 : fitRange 7 0 2 c0702 250 10 = true := by decide +kernel
theorem actual0702at260 : fitRange 7 0 2 c0702 260 10 = true := by decide +kernel
theorem actual0702at270 : fitRange 7 0 2 c0702 270 10 = true := by decide +kernel
theorem actual0702at280 : fitRange 7 0 2 c0702 280 10 = true := by decide +kernel
theorem actual0702at290 : fitRange 7 0 2 c0702 290 10 = true := by decide +kernel
theorem actual0702at300 : fitRange 7 0 2 c0702 300 4 = true := by decide +kernel

theorem fitted0702 : Fitted 7 0 2 c0702 := by
  have h : central 7 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0702at0 (fit_append (x:=10) (y:=10) actual0702at10 actual0702at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0702at30 actual0702at40) (fit_append (x:=10) (y:=10) actual0702at50 actual0702at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0702at70 actual0702at80) (fit_append (x:=10) (y:=10) actual0702at90 actual0702at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0702at110 actual0702at120) (fit_append (x:=10) (y:=10) actual0702at130 actual0702at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0702at150 actual0702at160) (fit_append (x:=10) (y:=10) actual0702at170 actual0702at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0702at190 actual0702at200) (fit_append (x:=10) (y:=10) actual0702at210 actual0702at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0702at230 actual0702at240) (fit_append (x:=10) (y:=10) actual0702at250 actual0702at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0702at270 actual0702at280) (fit_append (x:=10) (y:=4) actual0702at290 actual0702at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0702
