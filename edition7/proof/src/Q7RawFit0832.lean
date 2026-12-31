import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0832

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0832at0 : fitRange 8 3 2 c0832 0 10 = true := by decide +kernel
theorem actual0832at10 : fitRange 8 3 2 c0832 10 10 = true := by decide +kernel
theorem actual0832at20 : fitRange 8 3 2 c0832 20 10 = true := by decide +kernel
theorem actual0832at30 : fitRange 8 3 2 c0832 30 10 = true := by decide +kernel
theorem actual0832at40 : fitRange 8 3 2 c0832 40 10 = true := by decide +kernel
theorem actual0832at50 : fitRange 8 3 2 c0832 50 10 = true := by decide +kernel
theorem actual0832at60 : fitRange 8 3 2 c0832 60 10 = true := by decide +kernel
theorem actual0832at70 : fitRange 8 3 2 c0832 70 10 = true := by decide +kernel
theorem actual0832at80 : fitRange 8 3 2 c0832 80 10 = true := by decide +kernel
theorem actual0832at90 : fitRange 8 3 2 c0832 90 10 = true := by decide +kernel
theorem actual0832at100 : fitRange 8 3 2 c0832 100 10 = true := by decide +kernel
theorem actual0832at110 : fitRange 8 3 2 c0832 110 10 = true := by decide +kernel
theorem actual0832at120 : fitRange 8 3 2 c0832 120 10 = true := by decide +kernel
theorem actual0832at130 : fitRange 8 3 2 c0832 130 10 = true := by decide +kernel
theorem actual0832at140 : fitRange 8 3 2 c0832 140 10 = true := by decide +kernel
theorem actual0832at150 : fitRange 8 3 2 c0832 150 10 = true := by decide +kernel
theorem actual0832at160 : fitRange 8 3 2 c0832 160 10 = true := by decide +kernel
theorem actual0832at170 : fitRange 8 3 2 c0832 170 10 = true := by decide +kernel
theorem actual0832at180 : fitRange 8 3 2 c0832 180 10 = true := by decide +kernel
theorem actual0832at190 : fitRange 8 3 2 c0832 190 10 = true := by decide +kernel
theorem actual0832at200 : fitRange 8 3 2 c0832 200 10 = true := by decide +kernel
theorem actual0832at210 : fitRange 8 3 2 c0832 210 10 = true := by decide +kernel
theorem actual0832at220 : fitRange 8 3 2 c0832 220 10 = true := by decide +kernel
theorem actual0832at230 : fitRange 8 3 2 c0832 230 10 = true := by decide +kernel
theorem actual0832at240 : fitRange 8 3 2 c0832 240 10 = true := by decide +kernel
theorem actual0832at250 : fitRange 8 3 2 c0832 250 10 = true := by decide +kernel
theorem actual0832at260 : fitRange 8 3 2 c0832 260 10 = true := by decide +kernel
theorem actual0832at270 : fitRange 8 3 2 c0832 270 10 = true := by decide +kernel
theorem actual0832at280 : fitRange 8 3 2 c0832 280 10 = true := by decide +kernel
theorem actual0832at290 : fitRange 8 3 2 c0832 290 10 = true := by decide +kernel
theorem actual0832at300 : fitRange 8 3 2 c0832 300 8 = true := by decide +kernel

theorem fitted0832 : Fitted 8 3 2 c0832 := by
  have h : central 8 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0832at0 (fit_append (x:=10) (y:=10) actual0832at10 actual0832at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0832at30 actual0832at40) (fit_append (x:=10) (y:=10) actual0832at50 actual0832at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0832at70 actual0832at80) (fit_append (x:=10) (y:=10) actual0832at90 actual0832at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0832at110 actual0832at120) (fit_append (x:=10) (y:=10) actual0832at130 actual0832at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0832at150 actual0832at160) (fit_append (x:=10) (y:=10) actual0832at170 actual0832at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0832at190 actual0832at200) (fit_append (x:=10) (y:=10) actual0832at210 actual0832at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0832at230 actual0832at240) (fit_append (x:=10) (y:=10) actual0832at250 actual0832at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0832at270 actual0832at280) (fit_append (x:=10) (y:=8) actual0832at290 actual0832at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0832
