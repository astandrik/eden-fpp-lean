import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0600

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0600at0 : fitRange 6 0 0 c0600 0 10 = true := by decide +kernel
theorem actual0600at10 : fitRange 6 0 0 c0600 10 10 = true := by decide +kernel
theorem actual0600at20 : fitRange 6 0 0 c0600 20 10 = true := by decide +kernel
theorem actual0600at30 : fitRange 6 0 0 c0600 30 10 = true := by decide +kernel
theorem actual0600at40 : fitRange 6 0 0 c0600 40 10 = true := by decide +kernel
theorem actual0600at50 : fitRange 6 0 0 c0600 50 10 = true := by decide +kernel
theorem actual0600at60 : fitRange 6 0 0 c0600 60 10 = true := by decide +kernel
theorem actual0600at70 : fitRange 6 0 0 c0600 70 10 = true := by decide +kernel
theorem actual0600at80 : fitRange 6 0 0 c0600 80 10 = true := by decide +kernel
theorem actual0600at90 : fitRange 6 0 0 c0600 90 10 = true := by decide +kernel
theorem actual0600at100 : fitRange 6 0 0 c0600 100 10 = true := by decide +kernel
theorem actual0600at110 : fitRange 6 0 0 c0600 110 10 = true := by decide +kernel
theorem actual0600at120 : fitRange 6 0 0 c0600 120 10 = true := by decide +kernel
theorem actual0600at130 : fitRange 6 0 0 c0600 130 10 = true := by decide +kernel
theorem actual0600at140 : fitRange 6 0 0 c0600 140 10 = true := by decide +kernel
theorem actual0600at150 : fitRange 6 0 0 c0600 150 10 = true := by decide +kernel
theorem actual0600at160 : fitRange 6 0 0 c0600 160 10 = true := by decide +kernel
theorem actual0600at170 : fitRange 6 0 0 c0600 170 10 = true := by decide +kernel
theorem actual0600at180 : fitRange 6 0 0 c0600 180 10 = true := by decide +kernel
theorem actual0600at190 : fitRange 6 0 0 c0600 190 10 = true := by decide +kernel
theorem actual0600at200 : fitRange 6 0 0 c0600 200 10 = true := by decide +kernel
theorem actual0600at210 : fitRange 6 0 0 c0600 210 10 = true := by decide +kernel
theorem actual0600at220 : fitRange 6 0 0 c0600 220 10 = true := by decide +kernel
theorem actual0600at230 : fitRange 6 0 0 c0600 230 10 = true := by decide +kernel
theorem actual0600at240 : fitRange 6 0 0 c0600 240 10 = true := by decide +kernel
theorem actual0600at250 : fitRange 6 0 0 c0600 250 10 = true := by decide +kernel
theorem actual0600at260 : fitRange 6 0 0 c0600 260 10 = true := by decide +kernel
theorem actual0600at270 : fitRange 6 0 0 c0600 270 10 = true := by decide +kernel
theorem actual0600at280 : fitRange 6 0 0 c0600 280 10 = true := by decide +kernel
theorem actual0600at290 : fitRange 6 0 0 c0600 290 10 = true := by decide +kernel

theorem fitted0600 : Fitted 6 0 0 c0600 := by
  have h : central 6 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0600at0 (fit_append (x:=10) (y:=10) actual0600at10 actual0600at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0600at30 actual0600at40) (fit_append (x:=10) (y:=10) actual0600at50 actual0600at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0600at70 actual0600at80) (fit_append (x:=10) (y:=10) actual0600at90 actual0600at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0600at110 actual0600at120) (fit_append (x:=10) (y:=10) actual0600at130 actual0600at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0600at150 (fit_append (x:=10) (y:=10) actual0600at160 actual0600at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0600at180 actual0600at190) (fit_append (x:=10) (y:=10) actual0600at200 actual0600at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0600at220 actual0600at230) (fit_append (x:=10) (y:=10) actual0600at240 actual0600at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0600at260 actual0600at270) (fit_append (x:=10) (y:=10) actual0600at280 actual0600at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0600
