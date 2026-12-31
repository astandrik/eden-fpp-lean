import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0712

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0712at0 : fitRange 7 1 2 c0712 0 10 = true := by decide +kernel
theorem actual0712at10 : fitRange 7 1 2 c0712 10 10 = true := by decide +kernel
theorem actual0712at20 : fitRange 7 1 2 c0712 20 10 = true := by decide +kernel
theorem actual0712at30 : fitRange 7 1 2 c0712 30 10 = true := by decide +kernel
theorem actual0712at40 : fitRange 7 1 2 c0712 40 10 = true := by decide +kernel
theorem actual0712at50 : fitRange 7 1 2 c0712 50 10 = true := by decide +kernel
theorem actual0712at60 : fitRange 7 1 2 c0712 60 10 = true := by decide +kernel
theorem actual0712at70 : fitRange 7 1 2 c0712 70 10 = true := by decide +kernel
theorem actual0712at80 : fitRange 7 1 2 c0712 80 10 = true := by decide +kernel
theorem actual0712at90 : fitRange 7 1 2 c0712 90 10 = true := by decide +kernel
theorem actual0712at100 : fitRange 7 1 2 c0712 100 10 = true := by decide +kernel
theorem actual0712at110 : fitRange 7 1 2 c0712 110 10 = true := by decide +kernel
theorem actual0712at120 : fitRange 7 1 2 c0712 120 10 = true := by decide +kernel
theorem actual0712at130 : fitRange 7 1 2 c0712 130 10 = true := by decide +kernel
theorem actual0712at140 : fitRange 7 1 2 c0712 140 10 = true := by decide +kernel
theorem actual0712at150 : fitRange 7 1 2 c0712 150 10 = true := by decide +kernel
theorem actual0712at160 : fitRange 7 1 2 c0712 160 10 = true := by decide +kernel
theorem actual0712at170 : fitRange 7 1 2 c0712 170 10 = true := by decide +kernel
theorem actual0712at180 : fitRange 7 1 2 c0712 180 10 = true := by decide +kernel
theorem actual0712at190 : fitRange 7 1 2 c0712 190 10 = true := by decide +kernel
theorem actual0712at200 : fitRange 7 1 2 c0712 200 10 = true := by decide +kernel
theorem actual0712at210 : fitRange 7 1 2 c0712 210 10 = true := by decide +kernel
theorem actual0712at220 : fitRange 7 1 2 c0712 220 10 = true := by decide +kernel
theorem actual0712at230 : fitRange 7 1 2 c0712 230 10 = true := by decide +kernel
theorem actual0712at240 : fitRange 7 1 2 c0712 240 10 = true := by decide +kernel
theorem actual0712at250 : fitRange 7 1 2 c0712 250 10 = true := by decide +kernel
theorem actual0712at260 : fitRange 7 1 2 c0712 260 10 = true := by decide +kernel
theorem actual0712at270 : fitRange 7 1 2 c0712 270 10 = true := by decide +kernel
theorem actual0712at280 : fitRange 7 1 2 c0712 280 10 = true := by decide +kernel
theorem actual0712at290 : fitRange 7 1 2 c0712 290 10 = true := by decide +kernel
theorem actual0712at300 : fitRange 7 1 2 c0712 300 4 = true := by decide +kernel

theorem fitted0712 : Fitted 7 1 2 c0712 := by
  have h : central 7 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0712at0 (fit_append (x:=10) (y:=10) actual0712at10 actual0712at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0712at30 actual0712at40) (fit_append (x:=10) (y:=10) actual0712at50 actual0712at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0712at70 actual0712at80) (fit_append (x:=10) (y:=10) actual0712at90 actual0712at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0712at110 actual0712at120) (fit_append (x:=10) (y:=10) actual0712at130 actual0712at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0712at150 actual0712at160) (fit_append (x:=10) (y:=10) actual0712at170 actual0712at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0712at190 actual0712at200) (fit_append (x:=10) (y:=10) actual0712at210 actual0712at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0712at230 actual0712at240) (fit_append (x:=10) (y:=10) actual0712at250 actual0712at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0712at270 actual0712at280) (fit_append (x:=10) (y:=4) actual0712at290 actual0712at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0712
