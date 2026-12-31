import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0400

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0400at0 : fitRange 4 0 0 c0400 0 10 = true := by decide +kernel
theorem actual0400at10 : fitRange 4 0 0 c0400 10 10 = true := by decide +kernel
theorem actual0400at20 : fitRange 4 0 0 c0400 20 10 = true := by decide +kernel
theorem actual0400at30 : fitRange 4 0 0 c0400 30 10 = true := by decide +kernel
theorem actual0400at40 : fitRange 4 0 0 c0400 40 10 = true := by decide +kernel
theorem actual0400at50 : fitRange 4 0 0 c0400 50 10 = true := by decide +kernel
theorem actual0400at60 : fitRange 4 0 0 c0400 60 10 = true := by decide +kernel
theorem actual0400at70 : fitRange 4 0 0 c0400 70 10 = true := by decide +kernel
theorem actual0400at80 : fitRange 4 0 0 c0400 80 10 = true := by decide +kernel
theorem actual0400at90 : fitRange 4 0 0 c0400 90 10 = true := by decide +kernel
theorem actual0400at100 : fitRange 4 0 0 c0400 100 10 = true := by decide +kernel
theorem actual0400at110 : fitRange 4 0 0 c0400 110 10 = true := by decide +kernel
theorem actual0400at120 : fitRange 4 0 0 c0400 120 10 = true := by decide +kernel
theorem actual0400at130 : fitRange 4 0 0 c0400 130 10 = true := by decide +kernel
theorem actual0400at140 : fitRange 4 0 0 c0400 140 10 = true := by decide +kernel
theorem actual0400at150 : fitRange 4 0 0 c0400 150 10 = true := by decide +kernel
theorem actual0400at160 : fitRange 4 0 0 c0400 160 10 = true := by decide +kernel
theorem actual0400at170 : fitRange 4 0 0 c0400 170 10 = true := by decide +kernel
theorem actual0400at180 : fitRange 4 0 0 c0400 180 10 = true := by decide +kernel
theorem actual0400at190 : fitRange 4 0 0 c0400 190 10 = true := by decide +kernel
theorem actual0400at200 : fitRange 4 0 0 c0400 200 10 = true := by decide +kernel
theorem actual0400at210 : fitRange 4 0 0 c0400 210 10 = true := by decide +kernel
theorem actual0400at220 : fitRange 4 0 0 c0400 220 10 = true := by decide +kernel
theorem actual0400at230 : fitRange 4 0 0 c0400 230 10 = true := by decide +kernel
theorem actual0400at240 : fitRange 4 0 0 c0400 240 10 = true := by decide +kernel
theorem actual0400at250 : fitRange 4 0 0 c0400 250 10 = true := by decide +kernel
theorem actual0400at260 : fitRange 4 0 0 c0400 260 10 = true := by decide +kernel
theorem actual0400at270 : fitRange 4 0 0 c0400 270 10 = true := by decide +kernel
theorem actual0400at280 : fitRange 4 0 0 c0400 280 10 = true := by decide +kernel
theorem actual0400at290 : fitRange 4 0 0 c0400 290 2 = true := by decide +kernel

theorem fitted0400 : Fitted 4 0 0 c0400 := by
  have h : central 4 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0400at0 (fit_append (x:=10) (y:=10) actual0400at10 actual0400at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0400at30 actual0400at40) (fit_append (x:=10) (y:=10) actual0400at50 actual0400at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0400at70 actual0400at80) (fit_append (x:=10) (y:=10) actual0400at90 actual0400at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0400at110 actual0400at120) (fit_append (x:=10) (y:=10) actual0400at130 actual0400at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0400at150 (fit_append (x:=10) (y:=10) actual0400at160 actual0400at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0400at180 actual0400at190) (fit_append (x:=10) (y:=10) actual0400at200 actual0400at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0400at220 actual0400at230) (fit_append (x:=10) (y:=10) actual0400at240 actual0400at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0400at260 actual0400at270) (fit_append (x:=10) (y:=2) actual0400at280 actual0400at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0400
