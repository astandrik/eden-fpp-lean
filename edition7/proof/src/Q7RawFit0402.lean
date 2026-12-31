import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0402

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0402at0 : fitRange 4 0 2 c0402 0 10 = true := by decide +kernel
theorem actual0402at10 : fitRange 4 0 2 c0402 10 10 = true := by decide +kernel
theorem actual0402at20 : fitRange 4 0 2 c0402 20 10 = true := by decide +kernel
theorem actual0402at30 : fitRange 4 0 2 c0402 30 10 = true := by decide +kernel
theorem actual0402at40 : fitRange 4 0 2 c0402 40 10 = true := by decide +kernel
theorem actual0402at50 : fitRange 4 0 2 c0402 50 10 = true := by decide +kernel
theorem actual0402at60 : fitRange 4 0 2 c0402 60 10 = true := by decide +kernel
theorem actual0402at70 : fitRange 4 0 2 c0402 70 10 = true := by decide +kernel
theorem actual0402at80 : fitRange 4 0 2 c0402 80 10 = true := by decide +kernel
theorem actual0402at90 : fitRange 4 0 2 c0402 90 10 = true := by decide +kernel
theorem actual0402at100 : fitRange 4 0 2 c0402 100 10 = true := by decide +kernel
theorem actual0402at110 : fitRange 4 0 2 c0402 110 10 = true := by decide +kernel
theorem actual0402at120 : fitRange 4 0 2 c0402 120 10 = true := by decide +kernel
theorem actual0402at130 : fitRange 4 0 2 c0402 130 10 = true := by decide +kernel
theorem actual0402at140 : fitRange 4 0 2 c0402 140 10 = true := by decide +kernel
theorem actual0402at150 : fitRange 4 0 2 c0402 150 10 = true := by decide +kernel
theorem actual0402at160 : fitRange 4 0 2 c0402 160 10 = true := by decide +kernel
theorem actual0402at170 : fitRange 4 0 2 c0402 170 10 = true := by decide +kernel
theorem actual0402at180 : fitRange 4 0 2 c0402 180 10 = true := by decide +kernel
theorem actual0402at190 : fitRange 4 0 2 c0402 190 10 = true := by decide +kernel
theorem actual0402at200 : fitRange 4 0 2 c0402 200 10 = true := by decide +kernel
theorem actual0402at210 : fitRange 4 0 2 c0402 210 10 = true := by decide +kernel
theorem actual0402at220 : fitRange 4 0 2 c0402 220 10 = true := by decide +kernel
theorem actual0402at230 : fitRange 4 0 2 c0402 230 10 = true := by decide +kernel
theorem actual0402at240 : fitRange 4 0 2 c0402 240 10 = true := by decide +kernel
theorem actual0402at250 : fitRange 4 0 2 c0402 250 10 = true := by decide +kernel
theorem actual0402at260 : fitRange 4 0 2 c0402 260 10 = true := by decide +kernel
theorem actual0402at270 : fitRange 4 0 2 c0402 270 10 = true := by decide +kernel
theorem actual0402at280 : fitRange 4 0 2 c0402 280 10 = true := by decide +kernel
theorem actual0402at290 : fitRange 4 0 2 c0402 290 2 = true := by decide +kernel

theorem fitted0402 : Fitted 4 0 2 c0402 := by
  have h : central 4 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0402at0 (fit_append (x:=10) (y:=10) actual0402at10 actual0402at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0402at30 actual0402at40) (fit_append (x:=10) (y:=10) actual0402at50 actual0402at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0402at70 actual0402at80) (fit_append (x:=10) (y:=10) actual0402at90 actual0402at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0402at110 actual0402at120) (fit_append (x:=10) (y:=10) actual0402at130 actual0402at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0402at150 (fit_append (x:=10) (y:=10) actual0402at160 actual0402at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0402at180 actual0402at190) (fit_append (x:=10) (y:=10) actual0402at200 actual0402at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0402at220 actual0402at230) (fit_append (x:=10) (y:=10) actual0402at240 actual0402at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0402at260 actual0402at270) (fit_append (x:=10) (y:=2) actual0402at280 actual0402at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0402
