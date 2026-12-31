import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0420

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0420at0 : fitRange 4 2 0 c0420 0 10 = true := by decide +kernel
theorem actual0420at10 : fitRange 4 2 0 c0420 10 10 = true := by decide +kernel
theorem actual0420at20 : fitRange 4 2 0 c0420 20 10 = true := by decide +kernel
theorem actual0420at30 : fitRange 4 2 0 c0420 30 10 = true := by decide +kernel
theorem actual0420at40 : fitRange 4 2 0 c0420 40 10 = true := by decide +kernel
theorem actual0420at50 : fitRange 4 2 0 c0420 50 10 = true := by decide +kernel
theorem actual0420at60 : fitRange 4 2 0 c0420 60 10 = true := by decide +kernel
theorem actual0420at70 : fitRange 4 2 0 c0420 70 10 = true := by decide +kernel
theorem actual0420at80 : fitRange 4 2 0 c0420 80 10 = true := by decide +kernel
theorem actual0420at90 : fitRange 4 2 0 c0420 90 10 = true := by decide +kernel
theorem actual0420at100 : fitRange 4 2 0 c0420 100 10 = true := by decide +kernel
theorem actual0420at110 : fitRange 4 2 0 c0420 110 10 = true := by decide +kernel
theorem actual0420at120 : fitRange 4 2 0 c0420 120 10 = true := by decide +kernel
theorem actual0420at130 : fitRange 4 2 0 c0420 130 10 = true := by decide +kernel
theorem actual0420at140 : fitRange 4 2 0 c0420 140 10 = true := by decide +kernel
theorem actual0420at150 : fitRange 4 2 0 c0420 150 10 = true := by decide +kernel
theorem actual0420at160 : fitRange 4 2 0 c0420 160 10 = true := by decide +kernel
theorem actual0420at170 : fitRange 4 2 0 c0420 170 10 = true := by decide +kernel
theorem actual0420at180 : fitRange 4 2 0 c0420 180 10 = true := by decide +kernel
theorem actual0420at190 : fitRange 4 2 0 c0420 190 10 = true := by decide +kernel
theorem actual0420at200 : fitRange 4 2 0 c0420 200 10 = true := by decide +kernel
theorem actual0420at210 : fitRange 4 2 0 c0420 210 10 = true := by decide +kernel
theorem actual0420at220 : fitRange 4 2 0 c0420 220 10 = true := by decide +kernel
theorem actual0420at230 : fitRange 4 2 0 c0420 230 10 = true := by decide +kernel
theorem actual0420at240 : fitRange 4 2 0 c0420 240 10 = true := by decide +kernel
theorem actual0420at250 : fitRange 4 2 0 c0420 250 10 = true := by decide +kernel
theorem actual0420at260 : fitRange 4 2 0 c0420 260 10 = true := by decide +kernel
theorem actual0420at270 : fitRange 4 2 0 c0420 270 10 = true := by decide +kernel
theorem actual0420at280 : fitRange 4 2 0 c0420 280 10 = true := by decide +kernel
theorem actual0420at290 : fitRange 4 2 0 c0420 290 2 = true := by decide +kernel

theorem fitted0420 : Fitted 4 2 0 c0420 := by
  have h : central 4 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0420at0 (fit_append (x:=10) (y:=10) actual0420at10 actual0420at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0420at30 actual0420at40) (fit_append (x:=10) (y:=10) actual0420at50 actual0420at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0420at70 actual0420at80) (fit_append (x:=10) (y:=10) actual0420at90 actual0420at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0420at110 actual0420at120) (fit_append (x:=10) (y:=10) actual0420at130 actual0420at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0420at150 (fit_append (x:=10) (y:=10) actual0420at160 actual0420at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0420at180 actual0420at190) (fit_append (x:=10) (y:=10) actual0420at200 actual0420at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0420at220 actual0420at230) (fit_append (x:=10) (y:=10) actual0420at240 actual0420at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0420at260 actual0420at270) (fit_append (x:=10) (y:=2) actual0420at280 actual0420at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0420
