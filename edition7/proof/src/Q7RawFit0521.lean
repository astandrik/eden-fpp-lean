import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0521

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0521at0 : fitRange 5 2 1 c0521 0 10 = true := by decide +kernel
theorem actual0521at10 : fitRange 5 2 1 c0521 10 10 = true := by decide +kernel
theorem actual0521at20 : fitRange 5 2 1 c0521 20 10 = true := by decide +kernel
theorem actual0521at30 : fitRange 5 2 1 c0521 30 10 = true := by decide +kernel
theorem actual0521at40 : fitRange 5 2 1 c0521 40 10 = true := by decide +kernel
theorem actual0521at50 : fitRange 5 2 1 c0521 50 10 = true := by decide +kernel
theorem actual0521at60 : fitRange 5 2 1 c0521 60 10 = true := by decide +kernel
theorem actual0521at70 : fitRange 5 2 1 c0521 70 10 = true := by decide +kernel
theorem actual0521at80 : fitRange 5 2 1 c0521 80 10 = true := by decide +kernel
theorem actual0521at90 : fitRange 5 2 1 c0521 90 10 = true := by decide +kernel
theorem actual0521at100 : fitRange 5 2 1 c0521 100 10 = true := by decide +kernel
theorem actual0521at110 : fitRange 5 2 1 c0521 110 10 = true := by decide +kernel
theorem actual0521at120 : fitRange 5 2 1 c0521 120 10 = true := by decide +kernel
theorem actual0521at130 : fitRange 5 2 1 c0521 130 10 = true := by decide +kernel
theorem actual0521at140 : fitRange 5 2 1 c0521 140 10 = true := by decide +kernel
theorem actual0521at150 : fitRange 5 2 1 c0521 150 10 = true := by decide +kernel
theorem actual0521at160 : fitRange 5 2 1 c0521 160 10 = true := by decide +kernel
theorem actual0521at170 : fitRange 5 2 1 c0521 170 10 = true := by decide +kernel
theorem actual0521at180 : fitRange 5 2 1 c0521 180 10 = true := by decide +kernel
theorem actual0521at190 : fitRange 5 2 1 c0521 190 10 = true := by decide +kernel
theorem actual0521at200 : fitRange 5 2 1 c0521 200 10 = true := by decide +kernel
theorem actual0521at210 : fitRange 5 2 1 c0521 210 10 = true := by decide +kernel
theorem actual0521at220 : fitRange 5 2 1 c0521 220 10 = true := by decide +kernel
theorem actual0521at230 : fitRange 5 2 1 c0521 230 10 = true := by decide +kernel
theorem actual0521at240 : fitRange 5 2 1 c0521 240 10 = true := by decide +kernel
theorem actual0521at250 : fitRange 5 2 1 c0521 250 10 = true := by decide +kernel
theorem actual0521at260 : fitRange 5 2 1 c0521 260 10 = true := by decide +kernel
theorem actual0521at270 : fitRange 5 2 1 c0521 270 10 = true := by decide +kernel
theorem actual0521at280 : fitRange 5 2 1 c0521 280 10 = true := by decide +kernel
theorem actual0521at290 : fitRange 5 2 1 c0521 290 6 = true := by decide +kernel

theorem fitted0521 : Fitted 5 2 1 c0521 := by
  have h : central 5 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0521at0 (fit_append (x:=10) (y:=10) actual0521at10 actual0521at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0521at30 actual0521at40) (fit_append (x:=10) (y:=10) actual0521at50 actual0521at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0521at70 actual0521at80) (fit_append (x:=10) (y:=10) actual0521at90 actual0521at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0521at110 actual0521at120) (fit_append (x:=10) (y:=10) actual0521at130 actual0521at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0521at150 (fit_append (x:=10) (y:=10) actual0521at160 actual0521at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0521at180 actual0521at190) (fit_append (x:=10) (y:=10) actual0521at200 actual0521at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0521at220 actual0521at230) (fit_append (x:=10) (y:=10) actual0521at240 actual0521at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0521at260 actual0521at270) (fit_append (x:=10) (y:=6) actual0521at280 actual0521at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0521
