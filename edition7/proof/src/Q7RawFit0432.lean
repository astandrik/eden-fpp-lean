import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0432

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0432at0 : fitRange 4 3 2 c0432 0 10 = true := by decide +kernel
theorem actual0432at10 : fitRange 4 3 2 c0432 10 10 = true := by decide +kernel
theorem actual0432at20 : fitRange 4 3 2 c0432 20 10 = true := by decide +kernel
theorem actual0432at30 : fitRange 4 3 2 c0432 30 10 = true := by decide +kernel
theorem actual0432at40 : fitRange 4 3 2 c0432 40 10 = true := by decide +kernel
theorem actual0432at50 : fitRange 4 3 2 c0432 50 10 = true := by decide +kernel
theorem actual0432at60 : fitRange 4 3 2 c0432 60 10 = true := by decide +kernel
theorem actual0432at70 : fitRange 4 3 2 c0432 70 10 = true := by decide +kernel
theorem actual0432at80 : fitRange 4 3 2 c0432 80 10 = true := by decide +kernel
theorem actual0432at90 : fitRange 4 3 2 c0432 90 10 = true := by decide +kernel
theorem actual0432at100 : fitRange 4 3 2 c0432 100 10 = true := by decide +kernel
theorem actual0432at110 : fitRange 4 3 2 c0432 110 10 = true := by decide +kernel
theorem actual0432at120 : fitRange 4 3 2 c0432 120 10 = true := by decide +kernel
theorem actual0432at130 : fitRange 4 3 2 c0432 130 10 = true := by decide +kernel
theorem actual0432at140 : fitRange 4 3 2 c0432 140 10 = true := by decide +kernel
theorem actual0432at150 : fitRange 4 3 2 c0432 150 10 = true := by decide +kernel
theorem actual0432at160 : fitRange 4 3 2 c0432 160 10 = true := by decide +kernel
theorem actual0432at170 : fitRange 4 3 2 c0432 170 10 = true := by decide +kernel
theorem actual0432at180 : fitRange 4 3 2 c0432 180 10 = true := by decide +kernel
theorem actual0432at190 : fitRange 4 3 2 c0432 190 10 = true := by decide +kernel
theorem actual0432at200 : fitRange 4 3 2 c0432 200 10 = true := by decide +kernel
theorem actual0432at210 : fitRange 4 3 2 c0432 210 10 = true := by decide +kernel
theorem actual0432at220 : fitRange 4 3 2 c0432 220 10 = true := by decide +kernel
theorem actual0432at230 : fitRange 4 3 2 c0432 230 10 = true := by decide +kernel
theorem actual0432at240 : fitRange 4 3 2 c0432 240 10 = true := by decide +kernel
theorem actual0432at250 : fitRange 4 3 2 c0432 250 10 = true := by decide +kernel
theorem actual0432at260 : fitRange 4 3 2 c0432 260 10 = true := by decide +kernel
theorem actual0432at270 : fitRange 4 3 2 c0432 270 10 = true := by decide +kernel
theorem actual0432at280 : fitRange 4 3 2 c0432 280 10 = true := by decide +kernel
theorem actual0432at290 : fitRange 4 3 2 c0432 290 2 = true := by decide +kernel

theorem fitted0432 : Fitted 4 3 2 c0432 := by
  have h : central 4 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0432at0 (fit_append (x:=10) (y:=10) actual0432at10 actual0432at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0432at30 actual0432at40) (fit_append (x:=10) (y:=10) actual0432at50 actual0432at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0432at70 actual0432at80) (fit_append (x:=10) (y:=10) actual0432at90 actual0432at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0432at110 actual0432at120) (fit_append (x:=10) (y:=10) actual0432at130 actual0432at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0432at150 (fit_append (x:=10) (y:=10) actual0432at160 actual0432at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0432at180 actual0432at190) (fit_append (x:=10) (y:=10) actual0432at200 actual0432at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0432at220 actual0432at230) (fit_append (x:=10) (y:=10) actual0432at240 actual0432at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0432at260 actual0432at270) (fit_append (x:=10) (y:=2) actual0432at280 actual0432at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0432
