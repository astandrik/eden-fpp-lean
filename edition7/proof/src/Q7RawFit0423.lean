import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0423

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0423at0 : fitRange 4 2 3 c0423 0 10 = true := by decide +kernel
theorem actual0423at10 : fitRange 4 2 3 c0423 10 10 = true := by decide +kernel
theorem actual0423at20 : fitRange 4 2 3 c0423 20 10 = true := by decide +kernel
theorem actual0423at30 : fitRange 4 2 3 c0423 30 10 = true := by decide +kernel
theorem actual0423at40 : fitRange 4 2 3 c0423 40 10 = true := by decide +kernel
theorem actual0423at50 : fitRange 4 2 3 c0423 50 10 = true := by decide +kernel
theorem actual0423at60 : fitRange 4 2 3 c0423 60 10 = true := by decide +kernel
theorem actual0423at70 : fitRange 4 2 3 c0423 70 10 = true := by decide +kernel
theorem actual0423at80 : fitRange 4 2 3 c0423 80 10 = true := by decide +kernel
theorem actual0423at90 : fitRange 4 2 3 c0423 90 10 = true := by decide +kernel
theorem actual0423at100 : fitRange 4 2 3 c0423 100 10 = true := by decide +kernel
theorem actual0423at110 : fitRange 4 2 3 c0423 110 10 = true := by decide +kernel
theorem actual0423at120 : fitRange 4 2 3 c0423 120 10 = true := by decide +kernel
theorem actual0423at130 : fitRange 4 2 3 c0423 130 10 = true := by decide +kernel
theorem actual0423at140 : fitRange 4 2 3 c0423 140 10 = true := by decide +kernel
theorem actual0423at150 : fitRange 4 2 3 c0423 150 10 = true := by decide +kernel
theorem actual0423at160 : fitRange 4 2 3 c0423 160 10 = true := by decide +kernel
theorem actual0423at170 : fitRange 4 2 3 c0423 170 10 = true := by decide +kernel
theorem actual0423at180 : fitRange 4 2 3 c0423 180 10 = true := by decide +kernel
theorem actual0423at190 : fitRange 4 2 3 c0423 190 10 = true := by decide +kernel
theorem actual0423at200 : fitRange 4 2 3 c0423 200 10 = true := by decide +kernel
theorem actual0423at210 : fitRange 4 2 3 c0423 210 10 = true := by decide +kernel
theorem actual0423at220 : fitRange 4 2 3 c0423 220 10 = true := by decide +kernel
theorem actual0423at230 : fitRange 4 2 3 c0423 230 10 = true := by decide +kernel
theorem actual0423at240 : fitRange 4 2 3 c0423 240 10 = true := by decide +kernel
theorem actual0423at250 : fitRange 4 2 3 c0423 250 10 = true := by decide +kernel
theorem actual0423at260 : fitRange 4 2 3 c0423 260 10 = true := by decide +kernel
theorem actual0423at270 : fitRange 4 2 3 c0423 270 10 = true := by decide +kernel
theorem actual0423at280 : fitRange 4 2 3 c0423 280 10 = true := by decide +kernel
theorem actual0423at290 : fitRange 4 2 3 c0423 290 2 = true := by decide +kernel

theorem fitted0423 : Fitted 4 2 3 c0423 := by
  have h : central 4 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0423at0 (fit_append (x:=10) (y:=10) actual0423at10 actual0423at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0423at30 actual0423at40) (fit_append (x:=10) (y:=10) actual0423at50 actual0423at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0423at70 actual0423at80) (fit_append (x:=10) (y:=10) actual0423at90 actual0423at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0423at110 actual0423at120) (fit_append (x:=10) (y:=10) actual0423at130 actual0423at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0423at150 (fit_append (x:=10) (y:=10) actual0423at160 actual0423at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0423at180 actual0423at190) (fit_append (x:=10) (y:=10) actual0423at200 actual0423at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0423at220 actual0423at230) (fit_append (x:=10) (y:=10) actual0423at240 actual0423at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0423at260 actual0423at270) (fit_append (x:=10) (y:=2) actual0423at280 actual0423at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0423
