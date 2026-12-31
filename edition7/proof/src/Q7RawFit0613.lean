import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0613

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0613at0 : fitRange 6 1 3 c0613 0 10 = true := by decide +kernel
theorem actual0613at10 : fitRange 6 1 3 c0613 10 10 = true := by decide +kernel
theorem actual0613at20 : fitRange 6 1 3 c0613 20 10 = true := by decide +kernel
theorem actual0613at30 : fitRange 6 1 3 c0613 30 10 = true := by decide +kernel
theorem actual0613at40 : fitRange 6 1 3 c0613 40 10 = true := by decide +kernel
theorem actual0613at50 : fitRange 6 1 3 c0613 50 10 = true := by decide +kernel
theorem actual0613at60 : fitRange 6 1 3 c0613 60 10 = true := by decide +kernel
theorem actual0613at70 : fitRange 6 1 3 c0613 70 10 = true := by decide +kernel
theorem actual0613at80 : fitRange 6 1 3 c0613 80 10 = true := by decide +kernel
theorem actual0613at90 : fitRange 6 1 3 c0613 90 10 = true := by decide +kernel
theorem actual0613at100 : fitRange 6 1 3 c0613 100 10 = true := by decide +kernel
theorem actual0613at110 : fitRange 6 1 3 c0613 110 10 = true := by decide +kernel
theorem actual0613at120 : fitRange 6 1 3 c0613 120 10 = true := by decide +kernel
theorem actual0613at130 : fitRange 6 1 3 c0613 130 10 = true := by decide +kernel
theorem actual0613at140 : fitRange 6 1 3 c0613 140 10 = true := by decide +kernel
theorem actual0613at150 : fitRange 6 1 3 c0613 150 10 = true := by decide +kernel
theorem actual0613at160 : fitRange 6 1 3 c0613 160 10 = true := by decide +kernel
theorem actual0613at170 : fitRange 6 1 3 c0613 170 10 = true := by decide +kernel
theorem actual0613at180 : fitRange 6 1 3 c0613 180 10 = true := by decide +kernel
theorem actual0613at190 : fitRange 6 1 3 c0613 190 10 = true := by decide +kernel
theorem actual0613at200 : fitRange 6 1 3 c0613 200 10 = true := by decide +kernel
theorem actual0613at210 : fitRange 6 1 3 c0613 210 10 = true := by decide +kernel
theorem actual0613at220 : fitRange 6 1 3 c0613 220 10 = true := by decide +kernel
theorem actual0613at230 : fitRange 6 1 3 c0613 230 10 = true := by decide +kernel
theorem actual0613at240 : fitRange 6 1 3 c0613 240 10 = true := by decide +kernel
theorem actual0613at250 : fitRange 6 1 3 c0613 250 10 = true := by decide +kernel
theorem actual0613at260 : fitRange 6 1 3 c0613 260 10 = true := by decide +kernel
theorem actual0613at270 : fitRange 6 1 3 c0613 270 10 = true := by decide +kernel
theorem actual0613at280 : fitRange 6 1 3 c0613 280 10 = true := by decide +kernel
theorem actual0613at290 : fitRange 6 1 3 c0613 290 10 = true := by decide +kernel

theorem fitted0613 : Fitted 6 1 3 c0613 := by
  have h : central 6 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0613at0 (fit_append (x:=10) (y:=10) actual0613at10 actual0613at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0613at30 actual0613at40) (fit_append (x:=10) (y:=10) actual0613at50 actual0613at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0613at70 actual0613at80) (fit_append (x:=10) (y:=10) actual0613at90 actual0613at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0613at110 actual0613at120) (fit_append (x:=10) (y:=10) actual0613at130 actual0613at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0613at150 (fit_append (x:=10) (y:=10) actual0613at160 actual0613at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0613at180 actual0613at190) (fit_append (x:=10) (y:=10) actual0613at200 actual0613at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0613at220 actual0613at230) (fit_append (x:=10) (y:=10) actual0613at240 actual0613at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0613at260 actual0613at270) (fit_append (x:=10) (y:=10) actual0613at280 actual0613at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0613
