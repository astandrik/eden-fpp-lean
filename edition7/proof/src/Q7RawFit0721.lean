import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0721

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0721at0 : fitRange 7 2 1 c0721 0 10 = true := by decide +kernel
theorem actual0721at10 : fitRange 7 2 1 c0721 10 10 = true := by decide +kernel
theorem actual0721at20 : fitRange 7 2 1 c0721 20 10 = true := by decide +kernel
theorem actual0721at30 : fitRange 7 2 1 c0721 30 10 = true := by decide +kernel
theorem actual0721at40 : fitRange 7 2 1 c0721 40 10 = true := by decide +kernel
theorem actual0721at50 : fitRange 7 2 1 c0721 50 10 = true := by decide +kernel
theorem actual0721at60 : fitRange 7 2 1 c0721 60 10 = true := by decide +kernel
theorem actual0721at70 : fitRange 7 2 1 c0721 70 10 = true := by decide +kernel
theorem actual0721at80 : fitRange 7 2 1 c0721 80 10 = true := by decide +kernel
theorem actual0721at90 : fitRange 7 2 1 c0721 90 10 = true := by decide +kernel
theorem actual0721at100 : fitRange 7 2 1 c0721 100 10 = true := by decide +kernel
theorem actual0721at110 : fitRange 7 2 1 c0721 110 10 = true := by decide +kernel
theorem actual0721at120 : fitRange 7 2 1 c0721 120 10 = true := by decide +kernel
theorem actual0721at130 : fitRange 7 2 1 c0721 130 10 = true := by decide +kernel
theorem actual0721at140 : fitRange 7 2 1 c0721 140 10 = true := by decide +kernel
theorem actual0721at150 : fitRange 7 2 1 c0721 150 10 = true := by decide +kernel
theorem actual0721at160 : fitRange 7 2 1 c0721 160 10 = true := by decide +kernel
theorem actual0721at170 : fitRange 7 2 1 c0721 170 10 = true := by decide +kernel
theorem actual0721at180 : fitRange 7 2 1 c0721 180 10 = true := by decide +kernel
theorem actual0721at190 : fitRange 7 2 1 c0721 190 10 = true := by decide +kernel
theorem actual0721at200 : fitRange 7 2 1 c0721 200 10 = true := by decide +kernel
theorem actual0721at210 : fitRange 7 2 1 c0721 210 10 = true := by decide +kernel
theorem actual0721at220 : fitRange 7 2 1 c0721 220 10 = true := by decide +kernel
theorem actual0721at230 : fitRange 7 2 1 c0721 230 10 = true := by decide +kernel
theorem actual0721at240 : fitRange 7 2 1 c0721 240 10 = true := by decide +kernel
theorem actual0721at250 : fitRange 7 2 1 c0721 250 10 = true := by decide +kernel
theorem actual0721at260 : fitRange 7 2 1 c0721 260 10 = true := by decide +kernel
theorem actual0721at270 : fitRange 7 2 1 c0721 270 10 = true := by decide +kernel
theorem actual0721at280 : fitRange 7 2 1 c0721 280 10 = true := by decide +kernel
theorem actual0721at290 : fitRange 7 2 1 c0721 290 10 = true := by decide +kernel
theorem actual0721at300 : fitRange 7 2 1 c0721 300 4 = true := by decide +kernel

theorem fitted0721 : Fitted 7 2 1 c0721 := by
  have h : central 7 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0721at0 (fit_append (x:=10) (y:=10) actual0721at10 actual0721at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0721at30 actual0721at40) (fit_append (x:=10) (y:=10) actual0721at50 actual0721at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0721at70 actual0721at80) (fit_append (x:=10) (y:=10) actual0721at90 actual0721at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0721at110 actual0721at120) (fit_append (x:=10) (y:=10) actual0721at130 actual0721at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0721at150 actual0721at160) (fit_append (x:=10) (y:=10) actual0721at170 actual0721at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0721at190 actual0721at200) (fit_append (x:=10) (y:=10) actual0721at210 actual0721at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0721at230 actual0721at240) (fit_append (x:=10) (y:=10) actual0721at250 actual0721at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0721at270 actual0721at280) (fit_append (x:=10) (y:=4) actual0721at290 actual0721at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0721
