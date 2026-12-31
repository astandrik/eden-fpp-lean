import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0503

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0503at0 : fitRange 5 0 3 c0503 0 10 = true := by decide +kernel
theorem actual0503at10 : fitRange 5 0 3 c0503 10 10 = true := by decide +kernel
theorem actual0503at20 : fitRange 5 0 3 c0503 20 10 = true := by decide +kernel
theorem actual0503at30 : fitRange 5 0 3 c0503 30 10 = true := by decide +kernel
theorem actual0503at40 : fitRange 5 0 3 c0503 40 10 = true := by decide +kernel
theorem actual0503at50 : fitRange 5 0 3 c0503 50 10 = true := by decide +kernel
theorem actual0503at60 : fitRange 5 0 3 c0503 60 10 = true := by decide +kernel
theorem actual0503at70 : fitRange 5 0 3 c0503 70 10 = true := by decide +kernel
theorem actual0503at80 : fitRange 5 0 3 c0503 80 10 = true := by decide +kernel
theorem actual0503at90 : fitRange 5 0 3 c0503 90 10 = true := by decide +kernel
theorem actual0503at100 : fitRange 5 0 3 c0503 100 10 = true := by decide +kernel
theorem actual0503at110 : fitRange 5 0 3 c0503 110 10 = true := by decide +kernel
theorem actual0503at120 : fitRange 5 0 3 c0503 120 10 = true := by decide +kernel
theorem actual0503at130 : fitRange 5 0 3 c0503 130 10 = true := by decide +kernel
theorem actual0503at140 : fitRange 5 0 3 c0503 140 10 = true := by decide +kernel
theorem actual0503at150 : fitRange 5 0 3 c0503 150 10 = true := by decide +kernel
theorem actual0503at160 : fitRange 5 0 3 c0503 160 10 = true := by decide +kernel
theorem actual0503at170 : fitRange 5 0 3 c0503 170 10 = true := by decide +kernel
theorem actual0503at180 : fitRange 5 0 3 c0503 180 10 = true := by decide +kernel
theorem actual0503at190 : fitRange 5 0 3 c0503 190 10 = true := by decide +kernel
theorem actual0503at200 : fitRange 5 0 3 c0503 200 10 = true := by decide +kernel
theorem actual0503at210 : fitRange 5 0 3 c0503 210 10 = true := by decide +kernel
theorem actual0503at220 : fitRange 5 0 3 c0503 220 10 = true := by decide +kernel
theorem actual0503at230 : fitRange 5 0 3 c0503 230 10 = true := by decide +kernel
theorem actual0503at240 : fitRange 5 0 3 c0503 240 10 = true := by decide +kernel
theorem actual0503at250 : fitRange 5 0 3 c0503 250 10 = true := by decide +kernel
theorem actual0503at260 : fitRange 5 0 3 c0503 260 10 = true := by decide +kernel
theorem actual0503at270 : fitRange 5 0 3 c0503 270 10 = true := by decide +kernel
theorem actual0503at280 : fitRange 5 0 3 c0503 280 10 = true := by decide +kernel
theorem actual0503at290 : fitRange 5 0 3 c0503 290 6 = true := by decide +kernel

theorem fitted0503 : Fitted 5 0 3 c0503 := by
  have h : central 5 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0503at0 (fit_append (x:=10) (y:=10) actual0503at10 actual0503at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0503at30 actual0503at40) (fit_append (x:=10) (y:=10) actual0503at50 actual0503at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0503at70 actual0503at80) (fit_append (x:=10) (y:=10) actual0503at90 actual0503at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0503at110 actual0503at120) (fit_append (x:=10) (y:=10) actual0503at130 actual0503at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0503at150 (fit_append (x:=10) (y:=10) actual0503at160 actual0503at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0503at180 actual0503at190) (fit_append (x:=10) (y:=10) actual0503at200 actual0503at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0503at220 actual0503at230) (fit_append (x:=10) (y:=10) actual0503at240 actual0503at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0503at260 actual0503at270) (fit_append (x:=10) (y:=6) actual0503at280 actual0503at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0503
