import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0610

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0610at0 : fitRange 6 1 0 c0610 0 10 = true := by decide +kernel
theorem actual0610at10 : fitRange 6 1 0 c0610 10 10 = true := by decide +kernel
theorem actual0610at20 : fitRange 6 1 0 c0610 20 10 = true := by decide +kernel
theorem actual0610at30 : fitRange 6 1 0 c0610 30 10 = true := by decide +kernel
theorem actual0610at40 : fitRange 6 1 0 c0610 40 10 = true := by decide +kernel
theorem actual0610at50 : fitRange 6 1 0 c0610 50 10 = true := by decide +kernel
theorem actual0610at60 : fitRange 6 1 0 c0610 60 10 = true := by decide +kernel
theorem actual0610at70 : fitRange 6 1 0 c0610 70 10 = true := by decide +kernel
theorem actual0610at80 : fitRange 6 1 0 c0610 80 10 = true := by decide +kernel
theorem actual0610at90 : fitRange 6 1 0 c0610 90 10 = true := by decide +kernel
theorem actual0610at100 : fitRange 6 1 0 c0610 100 10 = true := by decide +kernel
theorem actual0610at110 : fitRange 6 1 0 c0610 110 10 = true := by decide +kernel
theorem actual0610at120 : fitRange 6 1 0 c0610 120 10 = true := by decide +kernel
theorem actual0610at130 : fitRange 6 1 0 c0610 130 10 = true := by decide +kernel
theorem actual0610at140 : fitRange 6 1 0 c0610 140 10 = true := by decide +kernel
theorem actual0610at150 : fitRange 6 1 0 c0610 150 10 = true := by decide +kernel
theorem actual0610at160 : fitRange 6 1 0 c0610 160 10 = true := by decide +kernel
theorem actual0610at170 : fitRange 6 1 0 c0610 170 10 = true := by decide +kernel
theorem actual0610at180 : fitRange 6 1 0 c0610 180 10 = true := by decide +kernel
theorem actual0610at190 : fitRange 6 1 0 c0610 190 10 = true := by decide +kernel
theorem actual0610at200 : fitRange 6 1 0 c0610 200 10 = true := by decide +kernel
theorem actual0610at210 : fitRange 6 1 0 c0610 210 10 = true := by decide +kernel
theorem actual0610at220 : fitRange 6 1 0 c0610 220 10 = true := by decide +kernel
theorem actual0610at230 : fitRange 6 1 0 c0610 230 10 = true := by decide +kernel
theorem actual0610at240 : fitRange 6 1 0 c0610 240 10 = true := by decide +kernel
theorem actual0610at250 : fitRange 6 1 0 c0610 250 10 = true := by decide +kernel
theorem actual0610at260 : fitRange 6 1 0 c0610 260 10 = true := by decide +kernel
theorem actual0610at270 : fitRange 6 1 0 c0610 270 10 = true := by decide +kernel
theorem actual0610at280 : fitRange 6 1 0 c0610 280 10 = true := by decide +kernel
theorem actual0610at290 : fitRange 6 1 0 c0610 290 10 = true := by decide +kernel

theorem fitted0610 : Fitted 6 1 0 c0610 := by
  have h : central 6 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0610at0 (fit_append (x:=10) (y:=10) actual0610at10 actual0610at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0610at30 actual0610at40) (fit_append (x:=10) (y:=10) actual0610at50 actual0610at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0610at70 actual0610at80) (fit_append (x:=10) (y:=10) actual0610at90 actual0610at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0610at110 actual0610at120) (fit_append (x:=10) (y:=10) actual0610at130 actual0610at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0610at150 (fit_append (x:=10) (y:=10) actual0610at160 actual0610at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0610at180 actual0610at190) (fit_append (x:=10) (y:=10) actual0610at200 actual0610at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0610at220 actual0610at230) (fit_append (x:=10) (y:=10) actual0610at240 actual0610at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0610at260 actual0610at270) (fit_append (x:=10) (y:=10) actual0610at280 actual0610at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0610
