import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0422

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0422at0 : fitRange 4 2 2 c0422 0 10 = true := by decide +kernel
theorem actual0422at10 : fitRange 4 2 2 c0422 10 10 = true := by decide +kernel
theorem actual0422at20 : fitRange 4 2 2 c0422 20 10 = true := by decide +kernel
theorem actual0422at30 : fitRange 4 2 2 c0422 30 10 = true := by decide +kernel
theorem actual0422at40 : fitRange 4 2 2 c0422 40 10 = true := by decide +kernel
theorem actual0422at50 : fitRange 4 2 2 c0422 50 10 = true := by decide +kernel
theorem actual0422at60 : fitRange 4 2 2 c0422 60 10 = true := by decide +kernel
theorem actual0422at70 : fitRange 4 2 2 c0422 70 10 = true := by decide +kernel
theorem actual0422at80 : fitRange 4 2 2 c0422 80 10 = true := by decide +kernel
theorem actual0422at90 : fitRange 4 2 2 c0422 90 10 = true := by decide +kernel
theorem actual0422at100 : fitRange 4 2 2 c0422 100 10 = true := by decide +kernel
theorem actual0422at110 : fitRange 4 2 2 c0422 110 10 = true := by decide +kernel
theorem actual0422at120 : fitRange 4 2 2 c0422 120 10 = true := by decide +kernel
theorem actual0422at130 : fitRange 4 2 2 c0422 130 10 = true := by decide +kernel
theorem actual0422at140 : fitRange 4 2 2 c0422 140 10 = true := by decide +kernel
theorem actual0422at150 : fitRange 4 2 2 c0422 150 10 = true := by decide +kernel
theorem actual0422at160 : fitRange 4 2 2 c0422 160 10 = true := by decide +kernel
theorem actual0422at170 : fitRange 4 2 2 c0422 170 10 = true := by decide +kernel
theorem actual0422at180 : fitRange 4 2 2 c0422 180 10 = true := by decide +kernel
theorem actual0422at190 : fitRange 4 2 2 c0422 190 10 = true := by decide +kernel
theorem actual0422at200 : fitRange 4 2 2 c0422 200 10 = true := by decide +kernel
theorem actual0422at210 : fitRange 4 2 2 c0422 210 10 = true := by decide +kernel
theorem actual0422at220 : fitRange 4 2 2 c0422 220 10 = true := by decide +kernel
theorem actual0422at230 : fitRange 4 2 2 c0422 230 10 = true := by decide +kernel
theorem actual0422at240 : fitRange 4 2 2 c0422 240 10 = true := by decide +kernel
theorem actual0422at250 : fitRange 4 2 2 c0422 250 10 = true := by decide +kernel
theorem actual0422at260 : fitRange 4 2 2 c0422 260 10 = true := by decide +kernel
theorem actual0422at270 : fitRange 4 2 2 c0422 270 10 = true := by decide +kernel
theorem actual0422at280 : fitRange 4 2 2 c0422 280 10 = true := by decide +kernel
theorem actual0422at290 : fitRange 4 2 2 c0422 290 2 = true := by decide +kernel

theorem fitted0422 : Fitted 4 2 2 c0422 := by
  have h : central 4 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0422at0 (fit_append (x:=10) (y:=10) actual0422at10 actual0422at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0422at30 actual0422at40) (fit_append (x:=10) (y:=10) actual0422at50 actual0422at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0422at70 actual0422at80) (fit_append (x:=10) (y:=10) actual0422at90 actual0422at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0422at110 actual0422at120) (fit_append (x:=10) (y:=10) actual0422at130 actual0422at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0422at150 (fit_append (x:=10) (y:=10) actual0422at160 actual0422at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0422at180 actual0422at190) (fit_append (x:=10) (y:=10) actual0422at200 actual0422at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0422at220 actual0422at230) (fit_append (x:=10) (y:=10) actual0422at240 actual0422at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0422at260 actual0422at270) (fit_append (x:=10) (y:=2) actual0422at280 actual0422at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0422
