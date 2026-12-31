import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0801

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0801at0 : fitRange 8 0 1 c0801 0 10 = true := by decide +kernel
theorem actual0801at10 : fitRange 8 0 1 c0801 10 10 = true := by decide +kernel
theorem actual0801at20 : fitRange 8 0 1 c0801 20 10 = true := by decide +kernel
theorem actual0801at30 : fitRange 8 0 1 c0801 30 10 = true := by decide +kernel
theorem actual0801at40 : fitRange 8 0 1 c0801 40 10 = true := by decide +kernel
theorem actual0801at50 : fitRange 8 0 1 c0801 50 10 = true := by decide +kernel
theorem actual0801at60 : fitRange 8 0 1 c0801 60 10 = true := by decide +kernel
theorem actual0801at70 : fitRange 8 0 1 c0801 70 10 = true := by decide +kernel
theorem actual0801at80 : fitRange 8 0 1 c0801 80 10 = true := by decide +kernel
theorem actual0801at90 : fitRange 8 0 1 c0801 90 10 = true := by decide +kernel
theorem actual0801at100 : fitRange 8 0 1 c0801 100 10 = true := by decide +kernel
theorem actual0801at110 : fitRange 8 0 1 c0801 110 10 = true := by decide +kernel
theorem actual0801at120 : fitRange 8 0 1 c0801 120 10 = true := by decide +kernel
theorem actual0801at130 : fitRange 8 0 1 c0801 130 10 = true := by decide +kernel
theorem actual0801at140 : fitRange 8 0 1 c0801 140 10 = true := by decide +kernel
theorem actual0801at150 : fitRange 8 0 1 c0801 150 10 = true := by decide +kernel
theorem actual0801at160 : fitRange 8 0 1 c0801 160 10 = true := by decide +kernel
theorem actual0801at170 : fitRange 8 0 1 c0801 170 10 = true := by decide +kernel
theorem actual0801at180 : fitRange 8 0 1 c0801 180 10 = true := by decide +kernel
theorem actual0801at190 : fitRange 8 0 1 c0801 190 10 = true := by decide +kernel
theorem actual0801at200 : fitRange 8 0 1 c0801 200 10 = true := by decide +kernel
theorem actual0801at210 : fitRange 8 0 1 c0801 210 10 = true := by decide +kernel
theorem actual0801at220 : fitRange 8 0 1 c0801 220 10 = true := by decide +kernel
theorem actual0801at230 : fitRange 8 0 1 c0801 230 10 = true := by decide +kernel
theorem actual0801at240 : fitRange 8 0 1 c0801 240 10 = true := by decide +kernel
theorem actual0801at250 : fitRange 8 0 1 c0801 250 10 = true := by decide +kernel
theorem actual0801at260 : fitRange 8 0 1 c0801 260 10 = true := by decide +kernel
theorem actual0801at270 : fitRange 8 0 1 c0801 270 10 = true := by decide +kernel
theorem actual0801at280 : fitRange 8 0 1 c0801 280 10 = true := by decide +kernel
theorem actual0801at290 : fitRange 8 0 1 c0801 290 10 = true := by decide +kernel
theorem actual0801at300 : fitRange 8 0 1 c0801 300 8 = true := by decide +kernel

theorem fitted0801 : Fitted 8 0 1 c0801 := by
  have h : central 8 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0801at0 (fit_append (x:=10) (y:=10) actual0801at10 actual0801at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0801at30 actual0801at40) (fit_append (x:=10) (y:=10) actual0801at50 actual0801at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0801at70 actual0801at80) (fit_append (x:=10) (y:=10) actual0801at90 actual0801at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0801at110 actual0801at120) (fit_append (x:=10) (y:=10) actual0801at130 actual0801at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0801at150 actual0801at160) (fit_append (x:=10) (y:=10) actual0801at170 actual0801at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0801at190 actual0801at200) (fit_append (x:=10) (y:=10) actual0801at210 actual0801at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0801at230 actual0801at240) (fit_append (x:=10) (y:=10) actual0801at250 actual0801at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0801at270 actual0801at280) (fit_append (x:=10) (y:=8) actual0801at290 actual0801at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0801
