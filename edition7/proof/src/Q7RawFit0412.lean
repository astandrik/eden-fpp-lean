import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0412

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0412at0 : fitRange 4 1 2 c0412 0 10 = true := by decide +kernel
theorem actual0412at10 : fitRange 4 1 2 c0412 10 10 = true := by decide +kernel
theorem actual0412at20 : fitRange 4 1 2 c0412 20 10 = true := by decide +kernel
theorem actual0412at30 : fitRange 4 1 2 c0412 30 10 = true := by decide +kernel
theorem actual0412at40 : fitRange 4 1 2 c0412 40 10 = true := by decide +kernel
theorem actual0412at50 : fitRange 4 1 2 c0412 50 10 = true := by decide +kernel
theorem actual0412at60 : fitRange 4 1 2 c0412 60 10 = true := by decide +kernel
theorem actual0412at70 : fitRange 4 1 2 c0412 70 10 = true := by decide +kernel
theorem actual0412at80 : fitRange 4 1 2 c0412 80 10 = true := by decide +kernel
theorem actual0412at90 : fitRange 4 1 2 c0412 90 10 = true := by decide +kernel
theorem actual0412at100 : fitRange 4 1 2 c0412 100 10 = true := by decide +kernel
theorem actual0412at110 : fitRange 4 1 2 c0412 110 10 = true := by decide +kernel
theorem actual0412at120 : fitRange 4 1 2 c0412 120 10 = true := by decide +kernel
theorem actual0412at130 : fitRange 4 1 2 c0412 130 10 = true := by decide +kernel
theorem actual0412at140 : fitRange 4 1 2 c0412 140 10 = true := by decide +kernel
theorem actual0412at150 : fitRange 4 1 2 c0412 150 10 = true := by decide +kernel
theorem actual0412at160 : fitRange 4 1 2 c0412 160 10 = true := by decide +kernel
theorem actual0412at170 : fitRange 4 1 2 c0412 170 10 = true := by decide +kernel
theorem actual0412at180 : fitRange 4 1 2 c0412 180 10 = true := by decide +kernel
theorem actual0412at190 : fitRange 4 1 2 c0412 190 10 = true := by decide +kernel
theorem actual0412at200 : fitRange 4 1 2 c0412 200 10 = true := by decide +kernel
theorem actual0412at210 : fitRange 4 1 2 c0412 210 10 = true := by decide +kernel
theorem actual0412at220 : fitRange 4 1 2 c0412 220 10 = true := by decide +kernel
theorem actual0412at230 : fitRange 4 1 2 c0412 230 10 = true := by decide +kernel
theorem actual0412at240 : fitRange 4 1 2 c0412 240 10 = true := by decide +kernel
theorem actual0412at250 : fitRange 4 1 2 c0412 250 10 = true := by decide +kernel
theorem actual0412at260 : fitRange 4 1 2 c0412 260 10 = true := by decide +kernel
theorem actual0412at270 : fitRange 4 1 2 c0412 270 10 = true := by decide +kernel
theorem actual0412at280 : fitRange 4 1 2 c0412 280 10 = true := by decide +kernel
theorem actual0412at290 : fitRange 4 1 2 c0412 290 2 = true := by decide +kernel

theorem fitted0412 : Fitted 4 1 2 c0412 := by
  have h : central 4 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0412at0 (fit_append (x:=10) (y:=10) actual0412at10 actual0412at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0412at30 actual0412at40) (fit_append (x:=10) (y:=10) actual0412at50 actual0412at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0412at70 actual0412at80) (fit_append (x:=10) (y:=10) actual0412at90 actual0412at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0412at110 actual0412at120) (fit_append (x:=10) (y:=10) actual0412at130 actual0412at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0412at150 (fit_append (x:=10) (y:=10) actual0412at160 actual0412at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0412at180 actual0412at190) (fit_append (x:=10) (y:=10) actual0412at200 actual0412at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0412at220 actual0412at230) (fit_append (x:=10) (y:=10) actual0412at240 actual0412at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0412at260 actual0412at270) (fit_append (x:=10) (y:=2) actual0412at280 actual0412at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0412
