import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0811

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0811at0 : fitRange 8 1 1 c0811 0 10 = true := by decide +kernel
theorem actual0811at10 : fitRange 8 1 1 c0811 10 10 = true := by decide +kernel
theorem actual0811at20 : fitRange 8 1 1 c0811 20 10 = true := by decide +kernel
theorem actual0811at30 : fitRange 8 1 1 c0811 30 10 = true := by decide +kernel
theorem actual0811at40 : fitRange 8 1 1 c0811 40 10 = true := by decide +kernel
theorem actual0811at50 : fitRange 8 1 1 c0811 50 10 = true := by decide +kernel
theorem actual0811at60 : fitRange 8 1 1 c0811 60 10 = true := by decide +kernel
theorem actual0811at70 : fitRange 8 1 1 c0811 70 10 = true := by decide +kernel
theorem actual0811at80 : fitRange 8 1 1 c0811 80 10 = true := by decide +kernel
theorem actual0811at90 : fitRange 8 1 1 c0811 90 10 = true := by decide +kernel
theorem actual0811at100 : fitRange 8 1 1 c0811 100 10 = true := by decide +kernel
theorem actual0811at110 : fitRange 8 1 1 c0811 110 10 = true := by decide +kernel
theorem actual0811at120 : fitRange 8 1 1 c0811 120 10 = true := by decide +kernel
theorem actual0811at130 : fitRange 8 1 1 c0811 130 10 = true := by decide +kernel
theorem actual0811at140 : fitRange 8 1 1 c0811 140 10 = true := by decide +kernel
theorem actual0811at150 : fitRange 8 1 1 c0811 150 10 = true := by decide +kernel
theorem actual0811at160 : fitRange 8 1 1 c0811 160 10 = true := by decide +kernel
theorem actual0811at170 : fitRange 8 1 1 c0811 170 10 = true := by decide +kernel
theorem actual0811at180 : fitRange 8 1 1 c0811 180 10 = true := by decide +kernel
theorem actual0811at190 : fitRange 8 1 1 c0811 190 10 = true := by decide +kernel
theorem actual0811at200 : fitRange 8 1 1 c0811 200 10 = true := by decide +kernel
theorem actual0811at210 : fitRange 8 1 1 c0811 210 10 = true := by decide +kernel
theorem actual0811at220 : fitRange 8 1 1 c0811 220 10 = true := by decide +kernel
theorem actual0811at230 : fitRange 8 1 1 c0811 230 10 = true := by decide +kernel
theorem actual0811at240 : fitRange 8 1 1 c0811 240 10 = true := by decide +kernel
theorem actual0811at250 : fitRange 8 1 1 c0811 250 10 = true := by decide +kernel
theorem actual0811at260 : fitRange 8 1 1 c0811 260 10 = true := by decide +kernel
theorem actual0811at270 : fitRange 8 1 1 c0811 270 10 = true := by decide +kernel
theorem actual0811at280 : fitRange 8 1 1 c0811 280 10 = true := by decide +kernel
theorem actual0811at290 : fitRange 8 1 1 c0811 290 10 = true := by decide +kernel
theorem actual0811at300 : fitRange 8 1 1 c0811 300 8 = true := by decide +kernel

theorem fitted0811 : Fitted 8 1 1 c0811 := by
  have h : central 8 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0811at0 (fit_append (x:=10) (y:=10) actual0811at10 actual0811at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0811at30 actual0811at40) (fit_append (x:=10) (y:=10) actual0811at50 actual0811at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0811at70 actual0811at80) (fit_append (x:=10) (y:=10) actual0811at90 actual0811at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0811at110 actual0811at120) (fit_append (x:=10) (y:=10) actual0811at130 actual0811at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0811at150 actual0811at160) (fit_append (x:=10) (y:=10) actual0811at170 actual0811at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0811at190 actual0811at200) (fit_append (x:=10) (y:=10) actual0811at210 actual0811at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0811at230 actual0811at240) (fit_append (x:=10) (y:=10) actual0811at250 actual0811at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0811at270 actual0811at280) (fit_append (x:=10) (y:=8) actual0811at290 actual0811at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0811
