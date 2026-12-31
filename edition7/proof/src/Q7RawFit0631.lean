import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0631

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0631at0 : fitRange 6 3 1 c0631 0 10 = true := by decide +kernel
theorem actual0631at10 : fitRange 6 3 1 c0631 10 10 = true := by decide +kernel
theorem actual0631at20 : fitRange 6 3 1 c0631 20 10 = true := by decide +kernel
theorem actual0631at30 : fitRange 6 3 1 c0631 30 10 = true := by decide +kernel
theorem actual0631at40 : fitRange 6 3 1 c0631 40 10 = true := by decide +kernel
theorem actual0631at50 : fitRange 6 3 1 c0631 50 10 = true := by decide +kernel
theorem actual0631at60 : fitRange 6 3 1 c0631 60 10 = true := by decide +kernel
theorem actual0631at70 : fitRange 6 3 1 c0631 70 10 = true := by decide +kernel
theorem actual0631at80 : fitRange 6 3 1 c0631 80 10 = true := by decide +kernel
theorem actual0631at90 : fitRange 6 3 1 c0631 90 10 = true := by decide +kernel
theorem actual0631at100 : fitRange 6 3 1 c0631 100 10 = true := by decide +kernel
theorem actual0631at110 : fitRange 6 3 1 c0631 110 10 = true := by decide +kernel
theorem actual0631at120 : fitRange 6 3 1 c0631 120 10 = true := by decide +kernel
theorem actual0631at130 : fitRange 6 3 1 c0631 130 10 = true := by decide +kernel
theorem actual0631at140 : fitRange 6 3 1 c0631 140 10 = true := by decide +kernel
theorem actual0631at150 : fitRange 6 3 1 c0631 150 10 = true := by decide +kernel
theorem actual0631at160 : fitRange 6 3 1 c0631 160 10 = true := by decide +kernel
theorem actual0631at170 : fitRange 6 3 1 c0631 170 10 = true := by decide +kernel
theorem actual0631at180 : fitRange 6 3 1 c0631 180 10 = true := by decide +kernel
theorem actual0631at190 : fitRange 6 3 1 c0631 190 10 = true := by decide +kernel
theorem actual0631at200 : fitRange 6 3 1 c0631 200 10 = true := by decide +kernel
theorem actual0631at210 : fitRange 6 3 1 c0631 210 10 = true := by decide +kernel
theorem actual0631at220 : fitRange 6 3 1 c0631 220 10 = true := by decide +kernel
theorem actual0631at230 : fitRange 6 3 1 c0631 230 10 = true := by decide +kernel
theorem actual0631at240 : fitRange 6 3 1 c0631 240 10 = true := by decide +kernel
theorem actual0631at250 : fitRange 6 3 1 c0631 250 10 = true := by decide +kernel
theorem actual0631at260 : fitRange 6 3 1 c0631 260 10 = true := by decide +kernel
theorem actual0631at270 : fitRange 6 3 1 c0631 270 10 = true := by decide +kernel
theorem actual0631at280 : fitRange 6 3 1 c0631 280 10 = true := by decide +kernel
theorem actual0631at290 : fitRange 6 3 1 c0631 290 10 = true := by decide +kernel

theorem fitted0631 : Fitted 6 3 1 c0631 := by
  have h : central 6 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0631at0 (fit_append (x:=10) (y:=10) actual0631at10 actual0631at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0631at30 actual0631at40) (fit_append (x:=10) (y:=10) actual0631at50 actual0631at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0631at70 actual0631at80) (fit_append (x:=10) (y:=10) actual0631at90 actual0631at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0631at110 actual0631at120) (fit_append (x:=10) (y:=10) actual0631at130 actual0631at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0631at150 (fit_append (x:=10) (y:=10) actual0631at160 actual0631at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0631at180 actual0631at190) (fit_append (x:=10) (y:=10) actual0631at200 actual0631at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0631at220 actual0631at230) (fit_append (x:=10) (y:=10) actual0631at240 actual0631at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0631at260 actual0631at270) (fit_append (x:=10) (y:=10) actual0631at280 actual0631at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0631
