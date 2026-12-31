import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0820

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0820at0 : fitRange 8 2 0 c0820 0 10 = true := by decide +kernel
theorem actual0820at10 : fitRange 8 2 0 c0820 10 10 = true := by decide +kernel
theorem actual0820at20 : fitRange 8 2 0 c0820 20 10 = true := by decide +kernel
theorem actual0820at30 : fitRange 8 2 0 c0820 30 10 = true := by decide +kernel
theorem actual0820at40 : fitRange 8 2 0 c0820 40 10 = true := by decide +kernel
theorem actual0820at50 : fitRange 8 2 0 c0820 50 10 = true := by decide +kernel
theorem actual0820at60 : fitRange 8 2 0 c0820 60 10 = true := by decide +kernel
theorem actual0820at70 : fitRange 8 2 0 c0820 70 10 = true := by decide +kernel
theorem actual0820at80 : fitRange 8 2 0 c0820 80 10 = true := by decide +kernel
theorem actual0820at90 : fitRange 8 2 0 c0820 90 10 = true := by decide +kernel
theorem actual0820at100 : fitRange 8 2 0 c0820 100 10 = true := by decide +kernel
theorem actual0820at110 : fitRange 8 2 0 c0820 110 10 = true := by decide +kernel
theorem actual0820at120 : fitRange 8 2 0 c0820 120 10 = true := by decide +kernel
theorem actual0820at130 : fitRange 8 2 0 c0820 130 10 = true := by decide +kernel
theorem actual0820at140 : fitRange 8 2 0 c0820 140 10 = true := by decide +kernel
theorem actual0820at150 : fitRange 8 2 0 c0820 150 10 = true := by decide +kernel
theorem actual0820at160 : fitRange 8 2 0 c0820 160 10 = true := by decide +kernel
theorem actual0820at170 : fitRange 8 2 0 c0820 170 10 = true := by decide +kernel
theorem actual0820at180 : fitRange 8 2 0 c0820 180 10 = true := by decide +kernel
theorem actual0820at190 : fitRange 8 2 0 c0820 190 10 = true := by decide +kernel
theorem actual0820at200 : fitRange 8 2 0 c0820 200 10 = true := by decide +kernel
theorem actual0820at210 : fitRange 8 2 0 c0820 210 10 = true := by decide +kernel
theorem actual0820at220 : fitRange 8 2 0 c0820 220 10 = true := by decide +kernel
theorem actual0820at230 : fitRange 8 2 0 c0820 230 10 = true := by decide +kernel
theorem actual0820at240 : fitRange 8 2 0 c0820 240 10 = true := by decide +kernel
theorem actual0820at250 : fitRange 8 2 0 c0820 250 10 = true := by decide +kernel
theorem actual0820at260 : fitRange 8 2 0 c0820 260 10 = true := by decide +kernel
theorem actual0820at270 : fitRange 8 2 0 c0820 270 10 = true := by decide +kernel
theorem actual0820at280 : fitRange 8 2 0 c0820 280 10 = true := by decide +kernel
theorem actual0820at290 : fitRange 8 2 0 c0820 290 10 = true := by decide +kernel
theorem actual0820at300 : fitRange 8 2 0 c0820 300 8 = true := by decide +kernel

theorem fitted0820 : Fitted 8 2 0 c0820 := by
  have h : central 8 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0820at0 (fit_append (x:=10) (y:=10) actual0820at10 actual0820at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0820at30 actual0820at40) (fit_append (x:=10) (y:=10) actual0820at50 actual0820at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0820at70 actual0820at80) (fit_append (x:=10) (y:=10) actual0820at90 actual0820at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0820at110 actual0820at120) (fit_append (x:=10) (y:=10) actual0820at130 actual0820at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0820at150 actual0820at160) (fit_append (x:=10) (y:=10) actual0820at170 actual0820at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0820at190 actual0820at200) (fit_append (x:=10) (y:=10) actual0820at210 actual0820at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0820at230 actual0820at240) (fit_append (x:=10) (y:=10) actual0820at250 actual0820at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0820at270 actual0820at280) (fit_append (x:=10) (y:=8) actual0820at290 actual0820at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0820
