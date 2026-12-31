import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0802

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0802at0 : fitRange 8 0 2 c0802 0 10 = true := by decide +kernel
theorem actual0802at10 : fitRange 8 0 2 c0802 10 10 = true := by decide +kernel
theorem actual0802at20 : fitRange 8 0 2 c0802 20 10 = true := by decide +kernel
theorem actual0802at30 : fitRange 8 0 2 c0802 30 10 = true := by decide +kernel
theorem actual0802at40 : fitRange 8 0 2 c0802 40 10 = true := by decide +kernel
theorem actual0802at50 : fitRange 8 0 2 c0802 50 10 = true := by decide +kernel
theorem actual0802at60 : fitRange 8 0 2 c0802 60 10 = true := by decide +kernel
theorem actual0802at70 : fitRange 8 0 2 c0802 70 10 = true := by decide +kernel
theorem actual0802at80 : fitRange 8 0 2 c0802 80 10 = true := by decide +kernel
theorem actual0802at90 : fitRange 8 0 2 c0802 90 10 = true := by decide +kernel
theorem actual0802at100 : fitRange 8 0 2 c0802 100 10 = true := by decide +kernel
theorem actual0802at110 : fitRange 8 0 2 c0802 110 10 = true := by decide +kernel
theorem actual0802at120 : fitRange 8 0 2 c0802 120 10 = true := by decide +kernel
theorem actual0802at130 : fitRange 8 0 2 c0802 130 10 = true := by decide +kernel
theorem actual0802at140 : fitRange 8 0 2 c0802 140 10 = true := by decide +kernel
theorem actual0802at150 : fitRange 8 0 2 c0802 150 10 = true := by decide +kernel
theorem actual0802at160 : fitRange 8 0 2 c0802 160 10 = true := by decide +kernel
theorem actual0802at170 : fitRange 8 0 2 c0802 170 10 = true := by decide +kernel
theorem actual0802at180 : fitRange 8 0 2 c0802 180 10 = true := by decide +kernel
theorem actual0802at190 : fitRange 8 0 2 c0802 190 10 = true := by decide +kernel
theorem actual0802at200 : fitRange 8 0 2 c0802 200 10 = true := by decide +kernel
theorem actual0802at210 : fitRange 8 0 2 c0802 210 10 = true := by decide +kernel
theorem actual0802at220 : fitRange 8 0 2 c0802 220 10 = true := by decide +kernel
theorem actual0802at230 : fitRange 8 0 2 c0802 230 10 = true := by decide +kernel
theorem actual0802at240 : fitRange 8 0 2 c0802 240 10 = true := by decide +kernel
theorem actual0802at250 : fitRange 8 0 2 c0802 250 10 = true := by decide +kernel
theorem actual0802at260 : fitRange 8 0 2 c0802 260 10 = true := by decide +kernel
theorem actual0802at270 : fitRange 8 0 2 c0802 270 10 = true := by decide +kernel
theorem actual0802at280 : fitRange 8 0 2 c0802 280 10 = true := by decide +kernel
theorem actual0802at290 : fitRange 8 0 2 c0802 290 10 = true := by decide +kernel
theorem actual0802at300 : fitRange 8 0 2 c0802 300 8 = true := by decide +kernel

theorem fitted0802 : Fitted 8 0 2 c0802 := by
  have h : central 8 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0802at0 (fit_append (x:=10) (y:=10) actual0802at10 actual0802at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0802at30 actual0802at40) (fit_append (x:=10) (y:=10) actual0802at50 actual0802at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0802at70 actual0802at80) (fit_append (x:=10) (y:=10) actual0802at90 actual0802at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0802at110 actual0802at120) (fit_append (x:=10) (y:=10) actual0802at130 actual0802at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0802at150 actual0802at160) (fit_append (x:=10) (y:=10) actual0802at170 actual0802at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0802at190 actual0802at200) (fit_append (x:=10) (y:=10) actual0802at210 actual0802at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0802at230 actual0802at240) (fit_append (x:=10) (y:=10) actual0802at250 actual0802at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0802at270 actual0802at280) (fit_append (x:=10) (y:=8) actual0802at290 actual0802at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0802
