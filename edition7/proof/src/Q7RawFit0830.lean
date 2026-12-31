import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0830

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0830at0 : fitRange 8 3 0 c0830 0 10 = true := by decide +kernel
theorem actual0830at10 : fitRange 8 3 0 c0830 10 10 = true := by decide +kernel
theorem actual0830at20 : fitRange 8 3 0 c0830 20 10 = true := by decide +kernel
theorem actual0830at30 : fitRange 8 3 0 c0830 30 10 = true := by decide +kernel
theorem actual0830at40 : fitRange 8 3 0 c0830 40 10 = true := by decide +kernel
theorem actual0830at50 : fitRange 8 3 0 c0830 50 10 = true := by decide +kernel
theorem actual0830at60 : fitRange 8 3 0 c0830 60 10 = true := by decide +kernel
theorem actual0830at70 : fitRange 8 3 0 c0830 70 10 = true := by decide +kernel
theorem actual0830at80 : fitRange 8 3 0 c0830 80 10 = true := by decide +kernel
theorem actual0830at90 : fitRange 8 3 0 c0830 90 10 = true := by decide +kernel
theorem actual0830at100 : fitRange 8 3 0 c0830 100 10 = true := by decide +kernel
theorem actual0830at110 : fitRange 8 3 0 c0830 110 10 = true := by decide +kernel
theorem actual0830at120 : fitRange 8 3 0 c0830 120 10 = true := by decide +kernel
theorem actual0830at130 : fitRange 8 3 0 c0830 130 10 = true := by decide +kernel
theorem actual0830at140 : fitRange 8 3 0 c0830 140 10 = true := by decide +kernel
theorem actual0830at150 : fitRange 8 3 0 c0830 150 10 = true := by decide +kernel
theorem actual0830at160 : fitRange 8 3 0 c0830 160 10 = true := by decide +kernel
theorem actual0830at170 : fitRange 8 3 0 c0830 170 10 = true := by decide +kernel
theorem actual0830at180 : fitRange 8 3 0 c0830 180 10 = true := by decide +kernel
theorem actual0830at190 : fitRange 8 3 0 c0830 190 10 = true := by decide +kernel
theorem actual0830at200 : fitRange 8 3 0 c0830 200 10 = true := by decide +kernel
theorem actual0830at210 : fitRange 8 3 0 c0830 210 10 = true := by decide +kernel
theorem actual0830at220 : fitRange 8 3 0 c0830 220 10 = true := by decide +kernel
theorem actual0830at230 : fitRange 8 3 0 c0830 230 10 = true := by decide +kernel
theorem actual0830at240 : fitRange 8 3 0 c0830 240 10 = true := by decide +kernel
theorem actual0830at250 : fitRange 8 3 0 c0830 250 10 = true := by decide +kernel
theorem actual0830at260 : fitRange 8 3 0 c0830 260 10 = true := by decide +kernel
theorem actual0830at270 : fitRange 8 3 0 c0830 270 10 = true := by decide +kernel
theorem actual0830at280 : fitRange 8 3 0 c0830 280 10 = true := by decide +kernel
theorem actual0830at290 : fitRange 8 3 0 c0830 290 10 = true := by decide +kernel
theorem actual0830at300 : fitRange 8 3 0 c0830 300 8 = true := by decide +kernel

theorem fitted0830 : Fitted 8 3 0 c0830 := by
  have h : central 8 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0830at0 (fit_append (x:=10) (y:=10) actual0830at10 actual0830at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0830at30 actual0830at40) (fit_append (x:=10) (y:=10) actual0830at50 actual0830at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0830at70 actual0830at80) (fit_append (x:=10) (y:=10) actual0830at90 actual0830at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0830at110 actual0830at120) (fit_append (x:=10) (y:=10) actual0830at130 actual0830at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0830at150 actual0830at160) (fit_append (x:=10) (y:=10) actual0830at170 actual0830at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0830at190 actual0830at200) (fit_append (x:=10) (y:=10) actual0830at210 actual0830at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0830at230 actual0830at240) (fit_append (x:=10) (y:=10) actual0830at250 actual0830at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0830at270 actual0830at280) (fit_append (x:=10) (y:=8) actual0830at290 actual0830at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0830
