import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0833

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0833at0 : fitRange 8 3 3 c0833 0 10 = true := by decide +kernel
theorem actual0833at10 : fitRange 8 3 3 c0833 10 10 = true := by decide +kernel
theorem actual0833at20 : fitRange 8 3 3 c0833 20 10 = true := by decide +kernel
theorem actual0833at30 : fitRange 8 3 3 c0833 30 10 = true := by decide +kernel
theorem actual0833at40 : fitRange 8 3 3 c0833 40 10 = true := by decide +kernel
theorem actual0833at50 : fitRange 8 3 3 c0833 50 10 = true := by decide +kernel
theorem actual0833at60 : fitRange 8 3 3 c0833 60 10 = true := by decide +kernel
theorem actual0833at70 : fitRange 8 3 3 c0833 70 10 = true := by decide +kernel
theorem actual0833at80 : fitRange 8 3 3 c0833 80 10 = true := by decide +kernel
theorem actual0833at90 : fitRange 8 3 3 c0833 90 10 = true := by decide +kernel
theorem actual0833at100 : fitRange 8 3 3 c0833 100 10 = true := by decide +kernel
theorem actual0833at110 : fitRange 8 3 3 c0833 110 10 = true := by decide +kernel
theorem actual0833at120 : fitRange 8 3 3 c0833 120 10 = true := by decide +kernel
theorem actual0833at130 : fitRange 8 3 3 c0833 130 10 = true := by decide +kernel
theorem actual0833at140 : fitRange 8 3 3 c0833 140 10 = true := by decide +kernel
theorem actual0833at150 : fitRange 8 3 3 c0833 150 10 = true := by decide +kernel
theorem actual0833at160 : fitRange 8 3 3 c0833 160 10 = true := by decide +kernel
theorem actual0833at170 : fitRange 8 3 3 c0833 170 10 = true := by decide +kernel
theorem actual0833at180 : fitRange 8 3 3 c0833 180 10 = true := by decide +kernel
theorem actual0833at190 : fitRange 8 3 3 c0833 190 10 = true := by decide +kernel
theorem actual0833at200 : fitRange 8 3 3 c0833 200 10 = true := by decide +kernel
theorem actual0833at210 : fitRange 8 3 3 c0833 210 10 = true := by decide +kernel
theorem actual0833at220 : fitRange 8 3 3 c0833 220 10 = true := by decide +kernel
theorem actual0833at230 : fitRange 8 3 3 c0833 230 10 = true := by decide +kernel
theorem actual0833at240 : fitRange 8 3 3 c0833 240 10 = true := by decide +kernel
theorem actual0833at250 : fitRange 8 3 3 c0833 250 10 = true := by decide +kernel
theorem actual0833at260 : fitRange 8 3 3 c0833 260 10 = true := by decide +kernel
theorem actual0833at270 : fitRange 8 3 3 c0833 270 10 = true := by decide +kernel
theorem actual0833at280 : fitRange 8 3 3 c0833 280 10 = true := by decide +kernel
theorem actual0833at290 : fitRange 8 3 3 c0833 290 10 = true := by decide +kernel
theorem actual0833at300 : fitRange 8 3 3 c0833 300 8 = true := by decide +kernel

theorem fitted0833 : Fitted 8 3 3 c0833 := by
  have h : central 8 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0833at0 (fit_append (x:=10) (y:=10) actual0833at10 actual0833at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0833at30 actual0833at40) (fit_append (x:=10) (y:=10) actual0833at50 actual0833at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0833at70 actual0833at80) (fit_append (x:=10) (y:=10) actual0833at90 actual0833at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0833at110 actual0833at120) (fit_append (x:=10) (y:=10) actual0833at130 actual0833at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0833at150 actual0833at160) (fit_append (x:=10) (y:=10) actual0833at170 actual0833at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0833at190 actual0833at200) (fit_append (x:=10) (y:=10) actual0833at210 actual0833at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0833at230 actual0833at240) (fit_append (x:=10) (y:=10) actual0833at250 actual0833at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0833at270 actual0833at280) (fit_append (x:=10) (y:=8) actual0833at290 actual0833at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0833
