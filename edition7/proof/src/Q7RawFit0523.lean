import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0523

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0523at0 : fitRange 5 2 3 c0523 0 10 = true := by decide +kernel
theorem actual0523at10 : fitRange 5 2 3 c0523 10 10 = true := by decide +kernel
theorem actual0523at20 : fitRange 5 2 3 c0523 20 10 = true := by decide +kernel
theorem actual0523at30 : fitRange 5 2 3 c0523 30 10 = true := by decide +kernel
theorem actual0523at40 : fitRange 5 2 3 c0523 40 10 = true := by decide +kernel
theorem actual0523at50 : fitRange 5 2 3 c0523 50 10 = true := by decide +kernel
theorem actual0523at60 : fitRange 5 2 3 c0523 60 10 = true := by decide +kernel
theorem actual0523at70 : fitRange 5 2 3 c0523 70 10 = true := by decide +kernel
theorem actual0523at80 : fitRange 5 2 3 c0523 80 10 = true := by decide +kernel
theorem actual0523at90 : fitRange 5 2 3 c0523 90 10 = true := by decide +kernel
theorem actual0523at100 : fitRange 5 2 3 c0523 100 10 = true := by decide +kernel
theorem actual0523at110 : fitRange 5 2 3 c0523 110 10 = true := by decide +kernel
theorem actual0523at120 : fitRange 5 2 3 c0523 120 10 = true := by decide +kernel
theorem actual0523at130 : fitRange 5 2 3 c0523 130 10 = true := by decide +kernel
theorem actual0523at140 : fitRange 5 2 3 c0523 140 10 = true := by decide +kernel
theorem actual0523at150 : fitRange 5 2 3 c0523 150 10 = true := by decide +kernel
theorem actual0523at160 : fitRange 5 2 3 c0523 160 10 = true := by decide +kernel
theorem actual0523at170 : fitRange 5 2 3 c0523 170 10 = true := by decide +kernel
theorem actual0523at180 : fitRange 5 2 3 c0523 180 10 = true := by decide +kernel
theorem actual0523at190 : fitRange 5 2 3 c0523 190 10 = true := by decide +kernel
theorem actual0523at200 : fitRange 5 2 3 c0523 200 10 = true := by decide +kernel
theorem actual0523at210 : fitRange 5 2 3 c0523 210 10 = true := by decide +kernel
theorem actual0523at220 : fitRange 5 2 3 c0523 220 10 = true := by decide +kernel
theorem actual0523at230 : fitRange 5 2 3 c0523 230 10 = true := by decide +kernel
theorem actual0523at240 : fitRange 5 2 3 c0523 240 10 = true := by decide +kernel
theorem actual0523at250 : fitRange 5 2 3 c0523 250 10 = true := by decide +kernel
theorem actual0523at260 : fitRange 5 2 3 c0523 260 10 = true := by decide +kernel
theorem actual0523at270 : fitRange 5 2 3 c0523 270 10 = true := by decide +kernel
theorem actual0523at280 : fitRange 5 2 3 c0523 280 10 = true := by decide +kernel
theorem actual0523at290 : fitRange 5 2 3 c0523 290 6 = true := by decide +kernel

theorem fitted0523 : Fitted 5 2 3 c0523 := by
  have h : central 5 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0523at0 (fit_append (x:=10) (y:=10) actual0523at10 actual0523at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0523at30 actual0523at40) (fit_append (x:=10) (y:=10) actual0523at50 actual0523at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0523at70 actual0523at80) (fit_append (x:=10) (y:=10) actual0523at90 actual0523at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0523at110 actual0523at120) (fit_append (x:=10) (y:=10) actual0523at130 actual0523at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0523at150 (fit_append (x:=10) (y:=10) actual0523at160 actual0523at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0523at180 actual0523at190) (fit_append (x:=10) (y:=10) actual0523at200 actual0523at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0523at220 actual0523at230) (fit_append (x:=10) (y:=10) actual0523at240 actual0523at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0523at260 actual0523at270) (fit_append (x:=10) (y:=6) actual0523at280 actual0523at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0523
