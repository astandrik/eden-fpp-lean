import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0630

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0630at0 : fitRange 6 3 0 c0630 0 10 = true := by decide +kernel
theorem actual0630at10 : fitRange 6 3 0 c0630 10 10 = true := by decide +kernel
theorem actual0630at20 : fitRange 6 3 0 c0630 20 10 = true := by decide +kernel
theorem actual0630at30 : fitRange 6 3 0 c0630 30 10 = true := by decide +kernel
theorem actual0630at40 : fitRange 6 3 0 c0630 40 10 = true := by decide +kernel
theorem actual0630at50 : fitRange 6 3 0 c0630 50 10 = true := by decide +kernel
theorem actual0630at60 : fitRange 6 3 0 c0630 60 10 = true := by decide +kernel
theorem actual0630at70 : fitRange 6 3 0 c0630 70 10 = true := by decide +kernel
theorem actual0630at80 : fitRange 6 3 0 c0630 80 10 = true := by decide +kernel
theorem actual0630at90 : fitRange 6 3 0 c0630 90 10 = true := by decide +kernel
theorem actual0630at100 : fitRange 6 3 0 c0630 100 10 = true := by decide +kernel
theorem actual0630at110 : fitRange 6 3 0 c0630 110 10 = true := by decide +kernel
theorem actual0630at120 : fitRange 6 3 0 c0630 120 10 = true := by decide +kernel
theorem actual0630at130 : fitRange 6 3 0 c0630 130 10 = true := by decide +kernel
theorem actual0630at140 : fitRange 6 3 0 c0630 140 10 = true := by decide +kernel
theorem actual0630at150 : fitRange 6 3 0 c0630 150 10 = true := by decide +kernel
theorem actual0630at160 : fitRange 6 3 0 c0630 160 10 = true := by decide +kernel
theorem actual0630at170 : fitRange 6 3 0 c0630 170 10 = true := by decide +kernel
theorem actual0630at180 : fitRange 6 3 0 c0630 180 10 = true := by decide +kernel
theorem actual0630at190 : fitRange 6 3 0 c0630 190 10 = true := by decide +kernel
theorem actual0630at200 : fitRange 6 3 0 c0630 200 10 = true := by decide +kernel
theorem actual0630at210 : fitRange 6 3 0 c0630 210 10 = true := by decide +kernel
theorem actual0630at220 : fitRange 6 3 0 c0630 220 10 = true := by decide +kernel
theorem actual0630at230 : fitRange 6 3 0 c0630 230 10 = true := by decide +kernel
theorem actual0630at240 : fitRange 6 3 0 c0630 240 10 = true := by decide +kernel
theorem actual0630at250 : fitRange 6 3 0 c0630 250 10 = true := by decide +kernel
theorem actual0630at260 : fitRange 6 3 0 c0630 260 10 = true := by decide +kernel
theorem actual0630at270 : fitRange 6 3 0 c0630 270 10 = true := by decide +kernel
theorem actual0630at280 : fitRange 6 3 0 c0630 280 10 = true := by decide +kernel
theorem actual0630at290 : fitRange 6 3 0 c0630 290 10 = true := by decide +kernel

theorem fitted0630 : Fitted 6 3 0 c0630 := by
  have h : central 6 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0630at0 (fit_append (x:=10) (y:=10) actual0630at10 actual0630at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0630at30 actual0630at40) (fit_append (x:=10) (y:=10) actual0630at50 actual0630at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0630at70 actual0630at80) (fit_append (x:=10) (y:=10) actual0630at90 actual0630at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0630at110 actual0630at120) (fit_append (x:=10) (y:=10) actual0630at130 actual0630at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0630at150 (fit_append (x:=10) (y:=10) actual0630at160 actual0630at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0630at180 actual0630at190) (fit_append (x:=10) (y:=10) actual0630at200 actual0630at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0630at220 actual0630at230) (fit_append (x:=10) (y:=10) actual0630at240 actual0630at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0630at260 actual0630at270) (fit_append (x:=10) (y:=10) actual0630at280 actual0630at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0630
