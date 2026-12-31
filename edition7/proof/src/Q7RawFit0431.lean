import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0431

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0431at0 : fitRange 4 3 1 c0431 0 10 = true := by decide +kernel
theorem actual0431at10 : fitRange 4 3 1 c0431 10 10 = true := by decide +kernel
theorem actual0431at20 : fitRange 4 3 1 c0431 20 10 = true := by decide +kernel
theorem actual0431at30 : fitRange 4 3 1 c0431 30 10 = true := by decide +kernel
theorem actual0431at40 : fitRange 4 3 1 c0431 40 10 = true := by decide +kernel
theorem actual0431at50 : fitRange 4 3 1 c0431 50 10 = true := by decide +kernel
theorem actual0431at60 : fitRange 4 3 1 c0431 60 10 = true := by decide +kernel
theorem actual0431at70 : fitRange 4 3 1 c0431 70 10 = true := by decide +kernel
theorem actual0431at80 : fitRange 4 3 1 c0431 80 10 = true := by decide +kernel
theorem actual0431at90 : fitRange 4 3 1 c0431 90 10 = true := by decide +kernel
theorem actual0431at100 : fitRange 4 3 1 c0431 100 10 = true := by decide +kernel
theorem actual0431at110 : fitRange 4 3 1 c0431 110 10 = true := by decide +kernel
theorem actual0431at120 : fitRange 4 3 1 c0431 120 10 = true := by decide +kernel
theorem actual0431at130 : fitRange 4 3 1 c0431 130 10 = true := by decide +kernel
theorem actual0431at140 : fitRange 4 3 1 c0431 140 10 = true := by decide +kernel
theorem actual0431at150 : fitRange 4 3 1 c0431 150 10 = true := by decide +kernel
theorem actual0431at160 : fitRange 4 3 1 c0431 160 10 = true := by decide +kernel
theorem actual0431at170 : fitRange 4 3 1 c0431 170 10 = true := by decide +kernel
theorem actual0431at180 : fitRange 4 3 1 c0431 180 10 = true := by decide +kernel
theorem actual0431at190 : fitRange 4 3 1 c0431 190 10 = true := by decide +kernel
theorem actual0431at200 : fitRange 4 3 1 c0431 200 10 = true := by decide +kernel
theorem actual0431at210 : fitRange 4 3 1 c0431 210 10 = true := by decide +kernel
theorem actual0431at220 : fitRange 4 3 1 c0431 220 10 = true := by decide +kernel
theorem actual0431at230 : fitRange 4 3 1 c0431 230 10 = true := by decide +kernel
theorem actual0431at240 : fitRange 4 3 1 c0431 240 10 = true := by decide +kernel
theorem actual0431at250 : fitRange 4 3 1 c0431 250 10 = true := by decide +kernel
theorem actual0431at260 : fitRange 4 3 1 c0431 260 10 = true := by decide +kernel
theorem actual0431at270 : fitRange 4 3 1 c0431 270 10 = true := by decide +kernel
theorem actual0431at280 : fitRange 4 3 1 c0431 280 10 = true := by decide +kernel
theorem actual0431at290 : fitRange 4 3 1 c0431 290 2 = true := by decide +kernel

theorem fitted0431 : Fitted 4 3 1 c0431 := by
  have h : central 4 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0431at0 (fit_append (x:=10) (y:=10) actual0431at10 actual0431at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0431at30 actual0431at40) (fit_append (x:=10) (y:=10) actual0431at50 actual0431at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0431at70 actual0431at80) (fit_append (x:=10) (y:=10) actual0431at90 actual0431at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0431at110 actual0431at120) (fit_append (x:=10) (y:=10) actual0431at130 actual0431at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0431at150 (fit_append (x:=10) (y:=10) actual0431at160 actual0431at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0431at180 actual0431at190) (fit_append (x:=10) (y:=10) actual0431at200 actual0431at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0431at220 actual0431at230) (fit_append (x:=10) (y:=10) actual0431at240 actual0431at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0431at260 actual0431at270) (fit_append (x:=10) (y:=2) actual0431at280 actual0431at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0431
