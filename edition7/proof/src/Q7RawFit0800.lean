import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0800

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0800at0 : fitRange 8 0 0 c0800 0 10 = true := by decide +kernel
theorem actual0800at10 : fitRange 8 0 0 c0800 10 10 = true := by decide +kernel
theorem actual0800at20 : fitRange 8 0 0 c0800 20 10 = true := by decide +kernel
theorem actual0800at30 : fitRange 8 0 0 c0800 30 10 = true := by decide +kernel
theorem actual0800at40 : fitRange 8 0 0 c0800 40 10 = true := by decide +kernel
theorem actual0800at50 : fitRange 8 0 0 c0800 50 10 = true := by decide +kernel
theorem actual0800at60 : fitRange 8 0 0 c0800 60 10 = true := by decide +kernel
theorem actual0800at70 : fitRange 8 0 0 c0800 70 10 = true := by decide +kernel
theorem actual0800at80 : fitRange 8 0 0 c0800 80 10 = true := by decide +kernel
theorem actual0800at90 : fitRange 8 0 0 c0800 90 10 = true := by decide +kernel
theorem actual0800at100 : fitRange 8 0 0 c0800 100 10 = true := by decide +kernel
theorem actual0800at110 : fitRange 8 0 0 c0800 110 10 = true := by decide +kernel
theorem actual0800at120 : fitRange 8 0 0 c0800 120 10 = true := by decide +kernel
theorem actual0800at130 : fitRange 8 0 0 c0800 130 10 = true := by decide +kernel
theorem actual0800at140 : fitRange 8 0 0 c0800 140 10 = true := by decide +kernel
theorem actual0800at150 : fitRange 8 0 0 c0800 150 10 = true := by decide +kernel
theorem actual0800at160 : fitRange 8 0 0 c0800 160 10 = true := by decide +kernel
theorem actual0800at170 : fitRange 8 0 0 c0800 170 10 = true := by decide +kernel
theorem actual0800at180 : fitRange 8 0 0 c0800 180 10 = true := by decide +kernel
theorem actual0800at190 : fitRange 8 0 0 c0800 190 10 = true := by decide +kernel
theorem actual0800at200 : fitRange 8 0 0 c0800 200 10 = true := by decide +kernel
theorem actual0800at210 : fitRange 8 0 0 c0800 210 10 = true := by decide +kernel
theorem actual0800at220 : fitRange 8 0 0 c0800 220 10 = true := by decide +kernel
theorem actual0800at230 : fitRange 8 0 0 c0800 230 10 = true := by decide +kernel
theorem actual0800at240 : fitRange 8 0 0 c0800 240 10 = true := by decide +kernel
theorem actual0800at250 : fitRange 8 0 0 c0800 250 10 = true := by decide +kernel
theorem actual0800at260 : fitRange 8 0 0 c0800 260 10 = true := by decide +kernel
theorem actual0800at270 : fitRange 8 0 0 c0800 270 10 = true := by decide +kernel
theorem actual0800at280 : fitRange 8 0 0 c0800 280 10 = true := by decide +kernel
theorem actual0800at290 : fitRange 8 0 0 c0800 290 10 = true := by decide +kernel
theorem actual0800at300 : fitRange 8 0 0 c0800 300 8 = true := by decide +kernel

theorem fitted0800 : Fitted 8 0 0 c0800 := by
  have h : central 8 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0800at0 (fit_append (x:=10) (y:=10) actual0800at10 actual0800at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0800at30 actual0800at40) (fit_append (x:=10) (y:=10) actual0800at50 actual0800at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0800at70 actual0800at80) (fit_append (x:=10) (y:=10) actual0800at90 actual0800at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0800at110 actual0800at120) (fit_append (x:=10) (y:=10) actual0800at130 actual0800at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0800at150 actual0800at160) (fit_append (x:=10) (y:=10) actual0800at170 actual0800at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0800at190 actual0800at200) (fit_append (x:=10) (y:=10) actual0800at210 actual0800at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0800at230 actual0800at240) (fit_append (x:=10) (y:=10) actual0800at250 actual0800at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0800at270 actual0800at280) (fit_append (x:=10) (y:=8) actual0800at290 actual0800at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0800
