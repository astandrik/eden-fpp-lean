import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0810

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0810at0 : fitRange 8 1 0 c0810 0 10 = true := by decide +kernel
theorem actual0810at10 : fitRange 8 1 0 c0810 10 10 = true := by decide +kernel
theorem actual0810at20 : fitRange 8 1 0 c0810 20 10 = true := by decide +kernel
theorem actual0810at30 : fitRange 8 1 0 c0810 30 10 = true := by decide +kernel
theorem actual0810at40 : fitRange 8 1 0 c0810 40 10 = true := by decide +kernel
theorem actual0810at50 : fitRange 8 1 0 c0810 50 10 = true := by decide +kernel
theorem actual0810at60 : fitRange 8 1 0 c0810 60 10 = true := by decide +kernel
theorem actual0810at70 : fitRange 8 1 0 c0810 70 10 = true := by decide +kernel
theorem actual0810at80 : fitRange 8 1 0 c0810 80 10 = true := by decide +kernel
theorem actual0810at90 : fitRange 8 1 0 c0810 90 10 = true := by decide +kernel
theorem actual0810at100 : fitRange 8 1 0 c0810 100 10 = true := by decide +kernel
theorem actual0810at110 : fitRange 8 1 0 c0810 110 10 = true := by decide +kernel
theorem actual0810at120 : fitRange 8 1 0 c0810 120 10 = true := by decide +kernel
theorem actual0810at130 : fitRange 8 1 0 c0810 130 10 = true := by decide +kernel
theorem actual0810at140 : fitRange 8 1 0 c0810 140 10 = true := by decide +kernel
theorem actual0810at150 : fitRange 8 1 0 c0810 150 10 = true := by decide +kernel
theorem actual0810at160 : fitRange 8 1 0 c0810 160 10 = true := by decide +kernel
theorem actual0810at170 : fitRange 8 1 0 c0810 170 10 = true := by decide +kernel
theorem actual0810at180 : fitRange 8 1 0 c0810 180 10 = true := by decide +kernel
theorem actual0810at190 : fitRange 8 1 0 c0810 190 10 = true := by decide +kernel
theorem actual0810at200 : fitRange 8 1 0 c0810 200 10 = true := by decide +kernel
theorem actual0810at210 : fitRange 8 1 0 c0810 210 10 = true := by decide +kernel
theorem actual0810at220 : fitRange 8 1 0 c0810 220 10 = true := by decide +kernel
theorem actual0810at230 : fitRange 8 1 0 c0810 230 10 = true := by decide +kernel
theorem actual0810at240 : fitRange 8 1 0 c0810 240 10 = true := by decide +kernel
theorem actual0810at250 : fitRange 8 1 0 c0810 250 10 = true := by decide +kernel
theorem actual0810at260 : fitRange 8 1 0 c0810 260 10 = true := by decide +kernel
theorem actual0810at270 : fitRange 8 1 0 c0810 270 10 = true := by decide +kernel
theorem actual0810at280 : fitRange 8 1 0 c0810 280 10 = true := by decide +kernel
theorem actual0810at290 : fitRange 8 1 0 c0810 290 10 = true := by decide +kernel
theorem actual0810at300 : fitRange 8 1 0 c0810 300 8 = true := by decide +kernel

theorem fitted0810 : Fitted 8 1 0 c0810 := by
  have h : central 8 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0810at0 (fit_append (x:=10) (y:=10) actual0810at10 actual0810at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0810at30 actual0810at40) (fit_append (x:=10) (y:=10) actual0810at50 actual0810at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0810at70 actual0810at80) (fit_append (x:=10) (y:=10) actual0810at90 actual0810at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0810at110 actual0810at120) (fit_append (x:=10) (y:=10) actual0810at130 actual0810at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0810at150 actual0810at160) (fit_append (x:=10) (y:=10) actual0810at170 actual0810at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0810at190 actual0810at200) (fit_append (x:=10) (y:=10) actual0810at210 actual0810at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0810at230 actual0810at240) (fit_append (x:=10) (y:=10) actual0810at250 actual0810at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0810at270 actual0810at280) (fit_append (x:=10) (y:=8) actual0810at290 actual0810at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0810
