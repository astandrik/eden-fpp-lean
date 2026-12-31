import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0511

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0511at0 : fitRange 5 1 1 c0511 0 10 = true := by decide +kernel
theorem actual0511at10 : fitRange 5 1 1 c0511 10 10 = true := by decide +kernel
theorem actual0511at20 : fitRange 5 1 1 c0511 20 10 = true := by decide +kernel
theorem actual0511at30 : fitRange 5 1 1 c0511 30 10 = true := by decide +kernel
theorem actual0511at40 : fitRange 5 1 1 c0511 40 10 = true := by decide +kernel
theorem actual0511at50 : fitRange 5 1 1 c0511 50 10 = true := by decide +kernel
theorem actual0511at60 : fitRange 5 1 1 c0511 60 10 = true := by decide +kernel
theorem actual0511at70 : fitRange 5 1 1 c0511 70 10 = true := by decide +kernel
theorem actual0511at80 : fitRange 5 1 1 c0511 80 10 = true := by decide +kernel
theorem actual0511at90 : fitRange 5 1 1 c0511 90 10 = true := by decide +kernel
theorem actual0511at100 : fitRange 5 1 1 c0511 100 10 = true := by decide +kernel
theorem actual0511at110 : fitRange 5 1 1 c0511 110 10 = true := by decide +kernel
theorem actual0511at120 : fitRange 5 1 1 c0511 120 10 = true := by decide +kernel
theorem actual0511at130 : fitRange 5 1 1 c0511 130 10 = true := by decide +kernel
theorem actual0511at140 : fitRange 5 1 1 c0511 140 10 = true := by decide +kernel
theorem actual0511at150 : fitRange 5 1 1 c0511 150 10 = true := by decide +kernel
theorem actual0511at160 : fitRange 5 1 1 c0511 160 10 = true := by decide +kernel
theorem actual0511at170 : fitRange 5 1 1 c0511 170 10 = true := by decide +kernel
theorem actual0511at180 : fitRange 5 1 1 c0511 180 10 = true := by decide +kernel
theorem actual0511at190 : fitRange 5 1 1 c0511 190 10 = true := by decide +kernel
theorem actual0511at200 : fitRange 5 1 1 c0511 200 10 = true := by decide +kernel
theorem actual0511at210 : fitRange 5 1 1 c0511 210 10 = true := by decide +kernel
theorem actual0511at220 : fitRange 5 1 1 c0511 220 10 = true := by decide +kernel
theorem actual0511at230 : fitRange 5 1 1 c0511 230 10 = true := by decide +kernel
theorem actual0511at240 : fitRange 5 1 1 c0511 240 10 = true := by decide +kernel
theorem actual0511at250 : fitRange 5 1 1 c0511 250 10 = true := by decide +kernel
theorem actual0511at260 : fitRange 5 1 1 c0511 260 10 = true := by decide +kernel
theorem actual0511at270 : fitRange 5 1 1 c0511 270 10 = true := by decide +kernel
theorem actual0511at280 : fitRange 5 1 1 c0511 280 10 = true := by decide +kernel
theorem actual0511at290 : fitRange 5 1 1 c0511 290 6 = true := by decide +kernel

theorem fitted0511 : Fitted 5 1 1 c0511 := by
  have h : central 5 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0511at0 (fit_append (x:=10) (y:=10) actual0511at10 actual0511at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0511at30 actual0511at40) (fit_append (x:=10) (y:=10) actual0511at50 actual0511at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0511at70 actual0511at80) (fit_append (x:=10) (y:=10) actual0511at90 actual0511at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0511at110 actual0511at120) (fit_append (x:=10) (y:=10) actual0511at130 actual0511at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0511at150 (fit_append (x:=10) (y:=10) actual0511at160 actual0511at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0511at180 actual0511at190) (fit_append (x:=10) (y:=10) actual0511at200 actual0511at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0511at220 actual0511at230) (fit_append (x:=10) (y:=10) actual0511at240 actual0511at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0511at260 actual0511at270) (fit_append (x:=10) (y:=6) actual0511at280 actual0511at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0511
