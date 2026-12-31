import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0622

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0622at0 : fitRange 6 2 2 c0622 0 10 = true := by decide +kernel
theorem actual0622at10 : fitRange 6 2 2 c0622 10 10 = true := by decide +kernel
theorem actual0622at20 : fitRange 6 2 2 c0622 20 10 = true := by decide +kernel
theorem actual0622at30 : fitRange 6 2 2 c0622 30 10 = true := by decide +kernel
theorem actual0622at40 : fitRange 6 2 2 c0622 40 10 = true := by decide +kernel
theorem actual0622at50 : fitRange 6 2 2 c0622 50 10 = true := by decide +kernel
theorem actual0622at60 : fitRange 6 2 2 c0622 60 10 = true := by decide +kernel
theorem actual0622at70 : fitRange 6 2 2 c0622 70 10 = true := by decide +kernel
theorem actual0622at80 : fitRange 6 2 2 c0622 80 10 = true := by decide +kernel
theorem actual0622at90 : fitRange 6 2 2 c0622 90 10 = true := by decide +kernel
theorem actual0622at100 : fitRange 6 2 2 c0622 100 10 = true := by decide +kernel
theorem actual0622at110 : fitRange 6 2 2 c0622 110 10 = true := by decide +kernel
theorem actual0622at120 : fitRange 6 2 2 c0622 120 10 = true := by decide +kernel
theorem actual0622at130 : fitRange 6 2 2 c0622 130 10 = true := by decide +kernel
theorem actual0622at140 : fitRange 6 2 2 c0622 140 10 = true := by decide +kernel
theorem actual0622at150 : fitRange 6 2 2 c0622 150 10 = true := by decide +kernel
theorem actual0622at160 : fitRange 6 2 2 c0622 160 10 = true := by decide +kernel
theorem actual0622at170 : fitRange 6 2 2 c0622 170 10 = true := by decide +kernel
theorem actual0622at180 : fitRange 6 2 2 c0622 180 10 = true := by decide +kernel
theorem actual0622at190 : fitRange 6 2 2 c0622 190 10 = true := by decide +kernel
theorem actual0622at200 : fitRange 6 2 2 c0622 200 10 = true := by decide +kernel
theorem actual0622at210 : fitRange 6 2 2 c0622 210 10 = true := by decide +kernel
theorem actual0622at220 : fitRange 6 2 2 c0622 220 10 = true := by decide +kernel
theorem actual0622at230 : fitRange 6 2 2 c0622 230 10 = true := by decide +kernel
theorem actual0622at240 : fitRange 6 2 2 c0622 240 10 = true := by decide +kernel
theorem actual0622at250 : fitRange 6 2 2 c0622 250 10 = true := by decide +kernel
theorem actual0622at260 : fitRange 6 2 2 c0622 260 10 = true := by decide +kernel
theorem actual0622at270 : fitRange 6 2 2 c0622 270 10 = true := by decide +kernel
theorem actual0622at280 : fitRange 6 2 2 c0622 280 10 = true := by decide +kernel
theorem actual0622at290 : fitRange 6 2 2 c0622 290 10 = true := by decide +kernel

theorem fitted0622 : Fitted 6 2 2 c0622 := by
  have h : central 6 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0622at0 (fit_append (x:=10) (y:=10) actual0622at10 actual0622at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0622at30 actual0622at40) (fit_append (x:=10) (y:=10) actual0622at50 actual0622at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0622at70 actual0622at80) (fit_append (x:=10) (y:=10) actual0622at90 actual0622at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0622at110 actual0622at120) (fit_append (x:=10) (y:=10) actual0622at130 actual0622at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0622at150 (fit_append (x:=10) (y:=10) actual0622at160 actual0622at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0622at180 actual0622at190) (fit_append (x:=10) (y:=10) actual0622at200 actual0622at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0622at220 actual0622at230) (fit_append (x:=10) (y:=10) actual0622at240 actual0622at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0622at260 actual0622at270) (fit_append (x:=10) (y:=10) actual0622at280 actual0622at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0622
