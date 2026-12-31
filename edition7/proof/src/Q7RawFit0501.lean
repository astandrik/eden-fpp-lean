import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0501

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0501at0 : fitRange 5 0 1 c0501 0 10 = true := by decide +kernel
theorem actual0501at10 : fitRange 5 0 1 c0501 10 10 = true := by decide +kernel
theorem actual0501at20 : fitRange 5 0 1 c0501 20 10 = true := by decide +kernel
theorem actual0501at30 : fitRange 5 0 1 c0501 30 10 = true := by decide +kernel
theorem actual0501at40 : fitRange 5 0 1 c0501 40 10 = true := by decide +kernel
theorem actual0501at50 : fitRange 5 0 1 c0501 50 10 = true := by decide +kernel
theorem actual0501at60 : fitRange 5 0 1 c0501 60 10 = true := by decide +kernel
theorem actual0501at70 : fitRange 5 0 1 c0501 70 10 = true := by decide +kernel
theorem actual0501at80 : fitRange 5 0 1 c0501 80 10 = true := by decide +kernel
theorem actual0501at90 : fitRange 5 0 1 c0501 90 10 = true := by decide +kernel
theorem actual0501at100 : fitRange 5 0 1 c0501 100 10 = true := by decide +kernel
theorem actual0501at110 : fitRange 5 0 1 c0501 110 10 = true := by decide +kernel
theorem actual0501at120 : fitRange 5 0 1 c0501 120 10 = true := by decide +kernel
theorem actual0501at130 : fitRange 5 0 1 c0501 130 10 = true := by decide +kernel
theorem actual0501at140 : fitRange 5 0 1 c0501 140 10 = true := by decide +kernel
theorem actual0501at150 : fitRange 5 0 1 c0501 150 10 = true := by decide +kernel
theorem actual0501at160 : fitRange 5 0 1 c0501 160 10 = true := by decide +kernel
theorem actual0501at170 : fitRange 5 0 1 c0501 170 10 = true := by decide +kernel
theorem actual0501at180 : fitRange 5 0 1 c0501 180 10 = true := by decide +kernel
theorem actual0501at190 : fitRange 5 0 1 c0501 190 10 = true := by decide +kernel
theorem actual0501at200 : fitRange 5 0 1 c0501 200 10 = true := by decide +kernel
theorem actual0501at210 : fitRange 5 0 1 c0501 210 10 = true := by decide +kernel
theorem actual0501at220 : fitRange 5 0 1 c0501 220 10 = true := by decide +kernel
theorem actual0501at230 : fitRange 5 0 1 c0501 230 10 = true := by decide +kernel
theorem actual0501at240 : fitRange 5 0 1 c0501 240 10 = true := by decide +kernel
theorem actual0501at250 : fitRange 5 0 1 c0501 250 10 = true := by decide +kernel
theorem actual0501at260 : fitRange 5 0 1 c0501 260 10 = true := by decide +kernel
theorem actual0501at270 : fitRange 5 0 1 c0501 270 10 = true := by decide +kernel
theorem actual0501at280 : fitRange 5 0 1 c0501 280 10 = true := by decide +kernel
theorem actual0501at290 : fitRange 5 0 1 c0501 290 6 = true := by decide +kernel

theorem fitted0501 : Fitted 5 0 1 c0501 := by
  have h : central 5 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0501at0 (fit_append (x:=10) (y:=10) actual0501at10 actual0501at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0501at30 actual0501at40) (fit_append (x:=10) (y:=10) actual0501at50 actual0501at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0501at70 actual0501at80) (fit_append (x:=10) (y:=10) actual0501at90 actual0501at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0501at110 actual0501at120) (fit_append (x:=10) (y:=10) actual0501at130 actual0501at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0501at150 (fit_append (x:=10) (y:=10) actual0501at160 actual0501at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0501at180 actual0501at190) (fit_append (x:=10) (y:=10) actual0501at200 actual0501at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0501at220 actual0501at230) (fit_append (x:=10) (y:=10) actual0501at240 actual0501at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0501at260 actual0501at270) (fit_append (x:=10) (y:=6) actual0501at280 actual0501at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0501
