import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0430

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0430at0 : fitRange 4 3 0 c0430 0 10 = true := by decide +kernel
theorem actual0430at10 : fitRange 4 3 0 c0430 10 10 = true := by decide +kernel
theorem actual0430at20 : fitRange 4 3 0 c0430 20 10 = true := by decide +kernel
theorem actual0430at30 : fitRange 4 3 0 c0430 30 10 = true := by decide +kernel
theorem actual0430at40 : fitRange 4 3 0 c0430 40 10 = true := by decide +kernel
theorem actual0430at50 : fitRange 4 3 0 c0430 50 10 = true := by decide +kernel
theorem actual0430at60 : fitRange 4 3 0 c0430 60 10 = true := by decide +kernel
theorem actual0430at70 : fitRange 4 3 0 c0430 70 10 = true := by decide +kernel
theorem actual0430at80 : fitRange 4 3 0 c0430 80 10 = true := by decide +kernel
theorem actual0430at90 : fitRange 4 3 0 c0430 90 10 = true := by decide +kernel
theorem actual0430at100 : fitRange 4 3 0 c0430 100 10 = true := by decide +kernel
theorem actual0430at110 : fitRange 4 3 0 c0430 110 10 = true := by decide +kernel
theorem actual0430at120 : fitRange 4 3 0 c0430 120 10 = true := by decide +kernel
theorem actual0430at130 : fitRange 4 3 0 c0430 130 10 = true := by decide +kernel
theorem actual0430at140 : fitRange 4 3 0 c0430 140 10 = true := by decide +kernel
theorem actual0430at150 : fitRange 4 3 0 c0430 150 10 = true := by decide +kernel
theorem actual0430at160 : fitRange 4 3 0 c0430 160 10 = true := by decide +kernel
theorem actual0430at170 : fitRange 4 3 0 c0430 170 10 = true := by decide +kernel
theorem actual0430at180 : fitRange 4 3 0 c0430 180 10 = true := by decide +kernel
theorem actual0430at190 : fitRange 4 3 0 c0430 190 10 = true := by decide +kernel
theorem actual0430at200 : fitRange 4 3 0 c0430 200 10 = true := by decide +kernel
theorem actual0430at210 : fitRange 4 3 0 c0430 210 10 = true := by decide +kernel
theorem actual0430at220 : fitRange 4 3 0 c0430 220 10 = true := by decide +kernel
theorem actual0430at230 : fitRange 4 3 0 c0430 230 10 = true := by decide +kernel
theorem actual0430at240 : fitRange 4 3 0 c0430 240 10 = true := by decide +kernel
theorem actual0430at250 : fitRange 4 3 0 c0430 250 10 = true := by decide +kernel
theorem actual0430at260 : fitRange 4 3 0 c0430 260 10 = true := by decide +kernel
theorem actual0430at270 : fitRange 4 3 0 c0430 270 10 = true := by decide +kernel
theorem actual0430at280 : fitRange 4 3 0 c0430 280 10 = true := by decide +kernel
theorem actual0430at290 : fitRange 4 3 0 c0430 290 2 = true := by decide +kernel

theorem fitted0430 : Fitted 4 3 0 c0430 := by
  have h : central 4 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0430at0 (fit_append (x:=10) (y:=10) actual0430at10 actual0430at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0430at30 actual0430at40) (fit_append (x:=10) (y:=10) actual0430at50 actual0430at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0430at70 actual0430at80) (fit_append (x:=10) (y:=10) actual0430at90 actual0430at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0430at110 actual0430at120) (fit_append (x:=10) (y:=10) actual0430at130 actual0430at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0430at150 (fit_append (x:=10) (y:=10) actual0430at160 actual0430at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0430at180 actual0430at190) (fit_append (x:=10) (y:=10) actual0430at200 actual0430at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0430at220 actual0430at230) (fit_append (x:=10) (y:=10) actual0430at240 actual0430at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0430at260 actual0430at270) (fit_append (x:=10) (y:=2) actual0430at280 actual0430at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0430
