import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0403

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0403at0 : fitRange 4 0 3 c0403 0 10 = true := by decide +kernel
theorem actual0403at10 : fitRange 4 0 3 c0403 10 10 = true := by decide +kernel
theorem actual0403at20 : fitRange 4 0 3 c0403 20 10 = true := by decide +kernel
theorem actual0403at30 : fitRange 4 0 3 c0403 30 10 = true := by decide +kernel
theorem actual0403at40 : fitRange 4 0 3 c0403 40 10 = true := by decide +kernel
theorem actual0403at50 : fitRange 4 0 3 c0403 50 10 = true := by decide +kernel
theorem actual0403at60 : fitRange 4 0 3 c0403 60 10 = true := by decide +kernel
theorem actual0403at70 : fitRange 4 0 3 c0403 70 10 = true := by decide +kernel
theorem actual0403at80 : fitRange 4 0 3 c0403 80 10 = true := by decide +kernel
theorem actual0403at90 : fitRange 4 0 3 c0403 90 10 = true := by decide +kernel
theorem actual0403at100 : fitRange 4 0 3 c0403 100 10 = true := by decide +kernel
theorem actual0403at110 : fitRange 4 0 3 c0403 110 10 = true := by decide +kernel
theorem actual0403at120 : fitRange 4 0 3 c0403 120 10 = true := by decide +kernel
theorem actual0403at130 : fitRange 4 0 3 c0403 130 10 = true := by decide +kernel
theorem actual0403at140 : fitRange 4 0 3 c0403 140 10 = true := by decide +kernel
theorem actual0403at150 : fitRange 4 0 3 c0403 150 10 = true := by decide +kernel
theorem actual0403at160 : fitRange 4 0 3 c0403 160 10 = true := by decide +kernel
theorem actual0403at170 : fitRange 4 0 3 c0403 170 10 = true := by decide +kernel
theorem actual0403at180 : fitRange 4 0 3 c0403 180 10 = true := by decide +kernel
theorem actual0403at190 : fitRange 4 0 3 c0403 190 10 = true := by decide +kernel
theorem actual0403at200 : fitRange 4 0 3 c0403 200 10 = true := by decide +kernel
theorem actual0403at210 : fitRange 4 0 3 c0403 210 10 = true := by decide +kernel
theorem actual0403at220 : fitRange 4 0 3 c0403 220 10 = true := by decide +kernel
theorem actual0403at230 : fitRange 4 0 3 c0403 230 10 = true := by decide +kernel
theorem actual0403at240 : fitRange 4 0 3 c0403 240 10 = true := by decide +kernel
theorem actual0403at250 : fitRange 4 0 3 c0403 250 10 = true := by decide +kernel
theorem actual0403at260 : fitRange 4 0 3 c0403 260 10 = true := by decide +kernel
theorem actual0403at270 : fitRange 4 0 3 c0403 270 10 = true := by decide +kernel
theorem actual0403at280 : fitRange 4 0 3 c0403 280 10 = true := by decide +kernel
theorem actual0403at290 : fitRange 4 0 3 c0403 290 2 = true := by decide +kernel

theorem fitted0403 : Fitted 4 0 3 c0403 := by
  have h : central 4 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0403at0 (fit_append (x:=10) (y:=10) actual0403at10 actual0403at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0403at30 actual0403at40) (fit_append (x:=10) (y:=10) actual0403at50 actual0403at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0403at70 actual0403at80) (fit_append (x:=10) (y:=10) actual0403at90 actual0403at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0403at110 actual0403at120) (fit_append (x:=10) (y:=10) actual0403at130 actual0403at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0403at150 (fit_append (x:=10) (y:=10) actual0403at160 actual0403at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0403at180 actual0403at190) (fit_append (x:=10) (y:=10) actual0403at200 actual0403at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0403at220 actual0403at230) (fit_append (x:=10) (y:=10) actual0403at240 actual0403at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0403at260 actual0403at270) (fit_append (x:=10) (y:=2) actual0403at280 actual0403at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0403
