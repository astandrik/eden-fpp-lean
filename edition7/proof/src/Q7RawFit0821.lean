import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0821

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0821at0 : fitRange 8 2 1 c0821 0 10 = true := by decide +kernel
theorem actual0821at10 : fitRange 8 2 1 c0821 10 10 = true := by decide +kernel
theorem actual0821at20 : fitRange 8 2 1 c0821 20 10 = true := by decide +kernel
theorem actual0821at30 : fitRange 8 2 1 c0821 30 10 = true := by decide +kernel
theorem actual0821at40 : fitRange 8 2 1 c0821 40 10 = true := by decide +kernel
theorem actual0821at50 : fitRange 8 2 1 c0821 50 10 = true := by decide +kernel
theorem actual0821at60 : fitRange 8 2 1 c0821 60 10 = true := by decide +kernel
theorem actual0821at70 : fitRange 8 2 1 c0821 70 10 = true := by decide +kernel
theorem actual0821at80 : fitRange 8 2 1 c0821 80 10 = true := by decide +kernel
theorem actual0821at90 : fitRange 8 2 1 c0821 90 10 = true := by decide +kernel
theorem actual0821at100 : fitRange 8 2 1 c0821 100 10 = true := by decide +kernel
theorem actual0821at110 : fitRange 8 2 1 c0821 110 10 = true := by decide +kernel
theorem actual0821at120 : fitRange 8 2 1 c0821 120 10 = true := by decide +kernel
theorem actual0821at130 : fitRange 8 2 1 c0821 130 10 = true := by decide +kernel
theorem actual0821at140 : fitRange 8 2 1 c0821 140 10 = true := by decide +kernel
theorem actual0821at150 : fitRange 8 2 1 c0821 150 10 = true := by decide +kernel
theorem actual0821at160 : fitRange 8 2 1 c0821 160 10 = true := by decide +kernel
theorem actual0821at170 : fitRange 8 2 1 c0821 170 10 = true := by decide +kernel
theorem actual0821at180 : fitRange 8 2 1 c0821 180 10 = true := by decide +kernel
theorem actual0821at190 : fitRange 8 2 1 c0821 190 10 = true := by decide +kernel
theorem actual0821at200 : fitRange 8 2 1 c0821 200 10 = true := by decide +kernel
theorem actual0821at210 : fitRange 8 2 1 c0821 210 10 = true := by decide +kernel
theorem actual0821at220 : fitRange 8 2 1 c0821 220 10 = true := by decide +kernel
theorem actual0821at230 : fitRange 8 2 1 c0821 230 10 = true := by decide +kernel
theorem actual0821at240 : fitRange 8 2 1 c0821 240 10 = true := by decide +kernel
theorem actual0821at250 : fitRange 8 2 1 c0821 250 10 = true := by decide +kernel
theorem actual0821at260 : fitRange 8 2 1 c0821 260 10 = true := by decide +kernel
theorem actual0821at270 : fitRange 8 2 1 c0821 270 10 = true := by decide +kernel
theorem actual0821at280 : fitRange 8 2 1 c0821 280 10 = true := by decide +kernel
theorem actual0821at290 : fitRange 8 2 1 c0821 290 10 = true := by decide +kernel
theorem actual0821at300 : fitRange 8 2 1 c0821 300 8 = true := by decide +kernel

theorem fitted0821 : Fitted 8 2 1 c0821 := by
  have h : central 8 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0821at0 (fit_append (x:=10) (y:=10) actual0821at10 actual0821at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0821at30 actual0821at40) (fit_append (x:=10) (y:=10) actual0821at50 actual0821at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0821at70 actual0821at80) (fit_append (x:=10) (y:=10) actual0821at90 actual0821at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0821at110 actual0821at120) (fit_append (x:=10) (y:=10) actual0821at130 actual0821at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0821at150 actual0821at160) (fit_append (x:=10) (y:=10) actual0821at170 actual0821at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0821at190 actual0821at200) (fit_append (x:=10) (y:=10) actual0821at210 actual0821at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0821at230 actual0821at240) (fit_append (x:=10) (y:=10) actual0821at250 actual0821at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0821at270 actual0821at280) (fit_append (x:=10) (y:=8) actual0821at290 actual0821at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0821
