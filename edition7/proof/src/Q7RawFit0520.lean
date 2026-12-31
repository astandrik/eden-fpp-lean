import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0520

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0520at0 : fitRange 5 2 0 c0520 0 10 = true := by decide +kernel
theorem actual0520at10 : fitRange 5 2 0 c0520 10 10 = true := by decide +kernel
theorem actual0520at20 : fitRange 5 2 0 c0520 20 10 = true := by decide +kernel
theorem actual0520at30 : fitRange 5 2 0 c0520 30 10 = true := by decide +kernel
theorem actual0520at40 : fitRange 5 2 0 c0520 40 10 = true := by decide +kernel
theorem actual0520at50 : fitRange 5 2 0 c0520 50 10 = true := by decide +kernel
theorem actual0520at60 : fitRange 5 2 0 c0520 60 10 = true := by decide +kernel
theorem actual0520at70 : fitRange 5 2 0 c0520 70 10 = true := by decide +kernel
theorem actual0520at80 : fitRange 5 2 0 c0520 80 10 = true := by decide +kernel
theorem actual0520at90 : fitRange 5 2 0 c0520 90 10 = true := by decide +kernel
theorem actual0520at100 : fitRange 5 2 0 c0520 100 10 = true := by decide +kernel
theorem actual0520at110 : fitRange 5 2 0 c0520 110 10 = true := by decide +kernel
theorem actual0520at120 : fitRange 5 2 0 c0520 120 10 = true := by decide +kernel
theorem actual0520at130 : fitRange 5 2 0 c0520 130 10 = true := by decide +kernel
theorem actual0520at140 : fitRange 5 2 0 c0520 140 10 = true := by decide +kernel
theorem actual0520at150 : fitRange 5 2 0 c0520 150 10 = true := by decide +kernel
theorem actual0520at160 : fitRange 5 2 0 c0520 160 10 = true := by decide +kernel
theorem actual0520at170 : fitRange 5 2 0 c0520 170 10 = true := by decide +kernel
theorem actual0520at180 : fitRange 5 2 0 c0520 180 10 = true := by decide +kernel
theorem actual0520at190 : fitRange 5 2 0 c0520 190 10 = true := by decide +kernel
theorem actual0520at200 : fitRange 5 2 0 c0520 200 10 = true := by decide +kernel
theorem actual0520at210 : fitRange 5 2 0 c0520 210 10 = true := by decide +kernel
theorem actual0520at220 : fitRange 5 2 0 c0520 220 10 = true := by decide +kernel
theorem actual0520at230 : fitRange 5 2 0 c0520 230 10 = true := by decide +kernel
theorem actual0520at240 : fitRange 5 2 0 c0520 240 10 = true := by decide +kernel
theorem actual0520at250 : fitRange 5 2 0 c0520 250 10 = true := by decide +kernel
theorem actual0520at260 : fitRange 5 2 0 c0520 260 10 = true := by decide +kernel
theorem actual0520at270 : fitRange 5 2 0 c0520 270 10 = true := by decide +kernel
theorem actual0520at280 : fitRange 5 2 0 c0520 280 10 = true := by decide +kernel
theorem actual0520at290 : fitRange 5 2 0 c0520 290 6 = true := by decide +kernel

theorem fitted0520 : Fitted 5 2 0 c0520 := by
  have h : central 5 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0520at0 (fit_append (x:=10) (y:=10) actual0520at10 actual0520at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0520at30 actual0520at40) (fit_append (x:=10) (y:=10) actual0520at50 actual0520at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0520at70 actual0520at80) (fit_append (x:=10) (y:=10) actual0520at90 actual0520at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0520at110 actual0520at120) (fit_append (x:=10) (y:=10) actual0520at130 actual0520at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0520at150 (fit_append (x:=10) (y:=10) actual0520at160 actual0520at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0520at180 actual0520at190) (fit_append (x:=10) (y:=10) actual0520at200 actual0520at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0520at220 actual0520at230) (fit_append (x:=10) (y:=10) actual0520at240 actual0520at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0520at260 actual0520at270) (fit_append (x:=10) (y:=6) actual0520at280 actual0520at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0520
