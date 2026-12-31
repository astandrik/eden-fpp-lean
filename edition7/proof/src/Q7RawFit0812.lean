import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0812

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0812at0 : fitRange 8 1 2 c0812 0 10 = true := by decide +kernel
theorem actual0812at10 : fitRange 8 1 2 c0812 10 10 = true := by decide +kernel
theorem actual0812at20 : fitRange 8 1 2 c0812 20 10 = true := by decide +kernel
theorem actual0812at30 : fitRange 8 1 2 c0812 30 10 = true := by decide +kernel
theorem actual0812at40 : fitRange 8 1 2 c0812 40 10 = true := by decide +kernel
theorem actual0812at50 : fitRange 8 1 2 c0812 50 10 = true := by decide +kernel
theorem actual0812at60 : fitRange 8 1 2 c0812 60 10 = true := by decide +kernel
theorem actual0812at70 : fitRange 8 1 2 c0812 70 10 = true := by decide +kernel
theorem actual0812at80 : fitRange 8 1 2 c0812 80 10 = true := by decide +kernel
theorem actual0812at90 : fitRange 8 1 2 c0812 90 10 = true := by decide +kernel
theorem actual0812at100 : fitRange 8 1 2 c0812 100 10 = true := by decide +kernel
theorem actual0812at110 : fitRange 8 1 2 c0812 110 10 = true := by decide +kernel
theorem actual0812at120 : fitRange 8 1 2 c0812 120 10 = true := by decide +kernel
theorem actual0812at130 : fitRange 8 1 2 c0812 130 10 = true := by decide +kernel
theorem actual0812at140 : fitRange 8 1 2 c0812 140 10 = true := by decide +kernel
theorem actual0812at150 : fitRange 8 1 2 c0812 150 10 = true := by decide +kernel
theorem actual0812at160 : fitRange 8 1 2 c0812 160 10 = true := by decide +kernel
theorem actual0812at170 : fitRange 8 1 2 c0812 170 10 = true := by decide +kernel
theorem actual0812at180 : fitRange 8 1 2 c0812 180 10 = true := by decide +kernel
theorem actual0812at190 : fitRange 8 1 2 c0812 190 10 = true := by decide +kernel
theorem actual0812at200 : fitRange 8 1 2 c0812 200 10 = true := by decide +kernel
theorem actual0812at210 : fitRange 8 1 2 c0812 210 10 = true := by decide +kernel
theorem actual0812at220 : fitRange 8 1 2 c0812 220 10 = true := by decide +kernel
theorem actual0812at230 : fitRange 8 1 2 c0812 230 10 = true := by decide +kernel
theorem actual0812at240 : fitRange 8 1 2 c0812 240 10 = true := by decide +kernel
theorem actual0812at250 : fitRange 8 1 2 c0812 250 10 = true := by decide +kernel
theorem actual0812at260 : fitRange 8 1 2 c0812 260 10 = true := by decide +kernel
theorem actual0812at270 : fitRange 8 1 2 c0812 270 10 = true := by decide +kernel
theorem actual0812at280 : fitRange 8 1 2 c0812 280 10 = true := by decide +kernel
theorem actual0812at290 : fitRange 8 1 2 c0812 290 10 = true := by decide +kernel
theorem actual0812at300 : fitRange 8 1 2 c0812 300 8 = true := by decide +kernel

theorem fitted0812 : Fitted 8 1 2 c0812 := by
  have h : central 8 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0812at0 (fit_append (x:=10) (y:=10) actual0812at10 actual0812at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0812at30 actual0812at40) (fit_append (x:=10) (y:=10) actual0812at50 actual0812at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0812at70 actual0812at80) (fit_append (x:=10) (y:=10) actual0812at90 actual0812at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0812at110 actual0812at120) (fit_append (x:=10) (y:=10) actual0812at130 actual0812at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0812at150 actual0812at160) (fit_append (x:=10) (y:=10) actual0812at170 actual0812at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0812at190 actual0812at200) (fit_append (x:=10) (y:=10) actual0812at210 actual0812at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0812at230 actual0812at240) (fit_append (x:=10) (y:=10) actual0812at250 actual0812at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0812at270 actual0812at280) (fit_append (x:=10) (y:=8) actual0812at290 actual0812at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0812
