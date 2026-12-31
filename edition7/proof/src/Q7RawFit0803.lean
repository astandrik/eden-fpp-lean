import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0803

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0803at0 : fitRange 8 0 3 c0803 0 10 = true := by decide +kernel
theorem actual0803at10 : fitRange 8 0 3 c0803 10 10 = true := by decide +kernel
theorem actual0803at20 : fitRange 8 0 3 c0803 20 10 = true := by decide +kernel
theorem actual0803at30 : fitRange 8 0 3 c0803 30 10 = true := by decide +kernel
theorem actual0803at40 : fitRange 8 0 3 c0803 40 10 = true := by decide +kernel
theorem actual0803at50 : fitRange 8 0 3 c0803 50 10 = true := by decide +kernel
theorem actual0803at60 : fitRange 8 0 3 c0803 60 10 = true := by decide +kernel
theorem actual0803at70 : fitRange 8 0 3 c0803 70 10 = true := by decide +kernel
theorem actual0803at80 : fitRange 8 0 3 c0803 80 10 = true := by decide +kernel
theorem actual0803at90 : fitRange 8 0 3 c0803 90 10 = true := by decide +kernel
theorem actual0803at100 : fitRange 8 0 3 c0803 100 10 = true := by decide +kernel
theorem actual0803at110 : fitRange 8 0 3 c0803 110 10 = true := by decide +kernel
theorem actual0803at120 : fitRange 8 0 3 c0803 120 10 = true := by decide +kernel
theorem actual0803at130 : fitRange 8 0 3 c0803 130 10 = true := by decide +kernel
theorem actual0803at140 : fitRange 8 0 3 c0803 140 10 = true := by decide +kernel
theorem actual0803at150 : fitRange 8 0 3 c0803 150 10 = true := by decide +kernel
theorem actual0803at160 : fitRange 8 0 3 c0803 160 10 = true := by decide +kernel
theorem actual0803at170 : fitRange 8 0 3 c0803 170 10 = true := by decide +kernel
theorem actual0803at180 : fitRange 8 0 3 c0803 180 10 = true := by decide +kernel
theorem actual0803at190 : fitRange 8 0 3 c0803 190 10 = true := by decide +kernel
theorem actual0803at200 : fitRange 8 0 3 c0803 200 10 = true := by decide +kernel
theorem actual0803at210 : fitRange 8 0 3 c0803 210 10 = true := by decide +kernel
theorem actual0803at220 : fitRange 8 0 3 c0803 220 10 = true := by decide +kernel
theorem actual0803at230 : fitRange 8 0 3 c0803 230 10 = true := by decide +kernel
theorem actual0803at240 : fitRange 8 0 3 c0803 240 10 = true := by decide +kernel
theorem actual0803at250 : fitRange 8 0 3 c0803 250 10 = true := by decide +kernel
theorem actual0803at260 : fitRange 8 0 3 c0803 260 10 = true := by decide +kernel
theorem actual0803at270 : fitRange 8 0 3 c0803 270 10 = true := by decide +kernel
theorem actual0803at280 : fitRange 8 0 3 c0803 280 10 = true := by decide +kernel
theorem actual0803at290 : fitRange 8 0 3 c0803 290 10 = true := by decide +kernel
theorem actual0803at300 : fitRange 8 0 3 c0803 300 8 = true := by decide +kernel

theorem fitted0803 : Fitted 8 0 3 c0803 := by
  have h : central 8 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0803at0 (fit_append (x:=10) (y:=10) actual0803at10 actual0803at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0803at30 actual0803at40) (fit_append (x:=10) (y:=10) actual0803at50 actual0803at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0803at70 actual0803at80) (fit_append (x:=10) (y:=10) actual0803at90 actual0803at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0803at110 actual0803at120) (fit_append (x:=10) (y:=10) actual0803at130 actual0803at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0803at150 actual0803at160) (fit_append (x:=10) (y:=10) actual0803at170 actual0803at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0803at190 actual0803at200) (fit_append (x:=10) (y:=10) actual0803at210 actual0803at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0803at230 actual0803at240) (fit_append (x:=10) (y:=10) actual0803at250 actual0803at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0803at270 actual0803at280) (fit_append (x:=10) (y:=8) actual0803at290 actual0803at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0803
