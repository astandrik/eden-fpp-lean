import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0421

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0421at0 : fitRange 4 2 1 c0421 0 10 = true := by decide +kernel
theorem actual0421at10 : fitRange 4 2 1 c0421 10 10 = true := by decide +kernel
theorem actual0421at20 : fitRange 4 2 1 c0421 20 10 = true := by decide +kernel
theorem actual0421at30 : fitRange 4 2 1 c0421 30 10 = true := by decide +kernel
theorem actual0421at40 : fitRange 4 2 1 c0421 40 10 = true := by decide +kernel
theorem actual0421at50 : fitRange 4 2 1 c0421 50 10 = true := by decide +kernel
theorem actual0421at60 : fitRange 4 2 1 c0421 60 10 = true := by decide +kernel
theorem actual0421at70 : fitRange 4 2 1 c0421 70 10 = true := by decide +kernel
theorem actual0421at80 : fitRange 4 2 1 c0421 80 10 = true := by decide +kernel
theorem actual0421at90 : fitRange 4 2 1 c0421 90 10 = true := by decide +kernel
theorem actual0421at100 : fitRange 4 2 1 c0421 100 10 = true := by decide +kernel
theorem actual0421at110 : fitRange 4 2 1 c0421 110 10 = true := by decide +kernel
theorem actual0421at120 : fitRange 4 2 1 c0421 120 10 = true := by decide +kernel
theorem actual0421at130 : fitRange 4 2 1 c0421 130 10 = true := by decide +kernel
theorem actual0421at140 : fitRange 4 2 1 c0421 140 10 = true := by decide +kernel
theorem actual0421at150 : fitRange 4 2 1 c0421 150 10 = true := by decide +kernel
theorem actual0421at160 : fitRange 4 2 1 c0421 160 10 = true := by decide +kernel
theorem actual0421at170 : fitRange 4 2 1 c0421 170 10 = true := by decide +kernel
theorem actual0421at180 : fitRange 4 2 1 c0421 180 10 = true := by decide +kernel
theorem actual0421at190 : fitRange 4 2 1 c0421 190 10 = true := by decide +kernel
theorem actual0421at200 : fitRange 4 2 1 c0421 200 10 = true := by decide +kernel
theorem actual0421at210 : fitRange 4 2 1 c0421 210 10 = true := by decide +kernel
theorem actual0421at220 : fitRange 4 2 1 c0421 220 10 = true := by decide +kernel
theorem actual0421at230 : fitRange 4 2 1 c0421 230 10 = true := by decide +kernel
theorem actual0421at240 : fitRange 4 2 1 c0421 240 10 = true := by decide +kernel
theorem actual0421at250 : fitRange 4 2 1 c0421 250 10 = true := by decide +kernel
theorem actual0421at260 : fitRange 4 2 1 c0421 260 10 = true := by decide +kernel
theorem actual0421at270 : fitRange 4 2 1 c0421 270 10 = true := by decide +kernel
theorem actual0421at280 : fitRange 4 2 1 c0421 280 10 = true := by decide +kernel
theorem actual0421at290 : fitRange 4 2 1 c0421 290 2 = true := by decide +kernel

theorem fitted0421 : Fitted 4 2 1 c0421 := by
  have h : central 4 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0421at0 (fit_append (x:=10) (y:=10) actual0421at10 actual0421at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0421at30 actual0421at40) (fit_append (x:=10) (y:=10) actual0421at50 actual0421at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0421at70 actual0421at80) (fit_append (x:=10) (y:=10) actual0421at90 actual0421at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0421at110 actual0421at120) (fit_append (x:=10) (y:=10) actual0421at130 actual0421at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0421at150 (fit_append (x:=10) (y:=10) actual0421at160 actual0421at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0421at180 actual0421at190) (fit_append (x:=10) (y:=10) actual0421at200 actual0421at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0421at220 actual0421at230) (fit_append (x:=10) (y:=10) actual0421at240 actual0421at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0421at260 actual0421at270) (fit_append (x:=10) (y:=2) actual0421at280 actual0421at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0421
