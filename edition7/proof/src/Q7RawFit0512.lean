import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0512

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0512at0 : fitRange 5 1 2 c0512 0 10 = true := by decide +kernel
theorem actual0512at10 : fitRange 5 1 2 c0512 10 10 = true := by decide +kernel
theorem actual0512at20 : fitRange 5 1 2 c0512 20 10 = true := by decide +kernel
theorem actual0512at30 : fitRange 5 1 2 c0512 30 10 = true := by decide +kernel
theorem actual0512at40 : fitRange 5 1 2 c0512 40 10 = true := by decide +kernel
theorem actual0512at50 : fitRange 5 1 2 c0512 50 10 = true := by decide +kernel
theorem actual0512at60 : fitRange 5 1 2 c0512 60 10 = true := by decide +kernel
theorem actual0512at70 : fitRange 5 1 2 c0512 70 10 = true := by decide +kernel
theorem actual0512at80 : fitRange 5 1 2 c0512 80 10 = true := by decide +kernel
theorem actual0512at90 : fitRange 5 1 2 c0512 90 10 = true := by decide +kernel
theorem actual0512at100 : fitRange 5 1 2 c0512 100 10 = true := by decide +kernel
theorem actual0512at110 : fitRange 5 1 2 c0512 110 10 = true := by decide +kernel
theorem actual0512at120 : fitRange 5 1 2 c0512 120 10 = true := by decide +kernel
theorem actual0512at130 : fitRange 5 1 2 c0512 130 10 = true := by decide +kernel
theorem actual0512at140 : fitRange 5 1 2 c0512 140 10 = true := by decide +kernel
theorem actual0512at150 : fitRange 5 1 2 c0512 150 10 = true := by decide +kernel
theorem actual0512at160 : fitRange 5 1 2 c0512 160 10 = true := by decide +kernel
theorem actual0512at170 : fitRange 5 1 2 c0512 170 10 = true := by decide +kernel
theorem actual0512at180 : fitRange 5 1 2 c0512 180 10 = true := by decide +kernel
theorem actual0512at190 : fitRange 5 1 2 c0512 190 10 = true := by decide +kernel
theorem actual0512at200 : fitRange 5 1 2 c0512 200 10 = true := by decide +kernel
theorem actual0512at210 : fitRange 5 1 2 c0512 210 10 = true := by decide +kernel
theorem actual0512at220 : fitRange 5 1 2 c0512 220 10 = true := by decide +kernel
theorem actual0512at230 : fitRange 5 1 2 c0512 230 10 = true := by decide +kernel
theorem actual0512at240 : fitRange 5 1 2 c0512 240 10 = true := by decide +kernel
theorem actual0512at250 : fitRange 5 1 2 c0512 250 10 = true := by decide +kernel
theorem actual0512at260 : fitRange 5 1 2 c0512 260 10 = true := by decide +kernel
theorem actual0512at270 : fitRange 5 1 2 c0512 270 10 = true := by decide +kernel
theorem actual0512at280 : fitRange 5 1 2 c0512 280 10 = true := by decide +kernel
theorem actual0512at290 : fitRange 5 1 2 c0512 290 6 = true := by decide +kernel

theorem fitted0512 : Fitted 5 1 2 c0512 := by
  have h : central 5 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0512at0 (fit_append (x:=10) (y:=10) actual0512at10 actual0512at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0512at30 actual0512at40) (fit_append (x:=10) (y:=10) actual0512at50 actual0512at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0512at70 actual0512at80) (fit_append (x:=10) (y:=10) actual0512at90 actual0512at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0512at110 actual0512at120) (fit_append (x:=10) (y:=10) actual0512at130 actual0512at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0512at150 (fit_append (x:=10) (y:=10) actual0512at160 actual0512at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0512at180 actual0512at190) (fit_append (x:=10) (y:=10) actual0512at200 actual0512at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0512at220 actual0512at230) (fit_append (x:=10) (y:=10) actual0512at240 actual0512at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0512at260 actual0512at270) (fit_append (x:=10) (y:=6) actual0512at280 actual0512at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0512
