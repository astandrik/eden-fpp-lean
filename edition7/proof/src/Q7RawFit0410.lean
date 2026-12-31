import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0410

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0410at0 : fitRange 4 1 0 c0410 0 10 = true := by decide +kernel
theorem actual0410at10 : fitRange 4 1 0 c0410 10 10 = true := by decide +kernel
theorem actual0410at20 : fitRange 4 1 0 c0410 20 10 = true := by decide +kernel
theorem actual0410at30 : fitRange 4 1 0 c0410 30 10 = true := by decide +kernel
theorem actual0410at40 : fitRange 4 1 0 c0410 40 10 = true := by decide +kernel
theorem actual0410at50 : fitRange 4 1 0 c0410 50 10 = true := by decide +kernel
theorem actual0410at60 : fitRange 4 1 0 c0410 60 10 = true := by decide +kernel
theorem actual0410at70 : fitRange 4 1 0 c0410 70 10 = true := by decide +kernel
theorem actual0410at80 : fitRange 4 1 0 c0410 80 10 = true := by decide +kernel
theorem actual0410at90 : fitRange 4 1 0 c0410 90 10 = true := by decide +kernel
theorem actual0410at100 : fitRange 4 1 0 c0410 100 10 = true := by decide +kernel
theorem actual0410at110 : fitRange 4 1 0 c0410 110 10 = true := by decide +kernel
theorem actual0410at120 : fitRange 4 1 0 c0410 120 10 = true := by decide +kernel
theorem actual0410at130 : fitRange 4 1 0 c0410 130 10 = true := by decide +kernel
theorem actual0410at140 : fitRange 4 1 0 c0410 140 10 = true := by decide +kernel
theorem actual0410at150 : fitRange 4 1 0 c0410 150 10 = true := by decide +kernel
theorem actual0410at160 : fitRange 4 1 0 c0410 160 10 = true := by decide +kernel
theorem actual0410at170 : fitRange 4 1 0 c0410 170 10 = true := by decide +kernel
theorem actual0410at180 : fitRange 4 1 0 c0410 180 10 = true := by decide +kernel
theorem actual0410at190 : fitRange 4 1 0 c0410 190 10 = true := by decide +kernel
theorem actual0410at200 : fitRange 4 1 0 c0410 200 10 = true := by decide +kernel
theorem actual0410at210 : fitRange 4 1 0 c0410 210 10 = true := by decide +kernel
theorem actual0410at220 : fitRange 4 1 0 c0410 220 10 = true := by decide +kernel
theorem actual0410at230 : fitRange 4 1 0 c0410 230 10 = true := by decide +kernel
theorem actual0410at240 : fitRange 4 1 0 c0410 240 10 = true := by decide +kernel
theorem actual0410at250 : fitRange 4 1 0 c0410 250 10 = true := by decide +kernel
theorem actual0410at260 : fitRange 4 1 0 c0410 260 10 = true := by decide +kernel
theorem actual0410at270 : fitRange 4 1 0 c0410 270 10 = true := by decide +kernel
theorem actual0410at280 : fitRange 4 1 0 c0410 280 10 = true := by decide +kernel
theorem actual0410at290 : fitRange 4 1 0 c0410 290 2 = true := by decide +kernel

theorem fitted0410 : Fitted 4 1 0 c0410 := by
  have h : central 4 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0410at0 (fit_append (x:=10) (y:=10) actual0410at10 actual0410at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0410at30 actual0410at40) (fit_append (x:=10) (y:=10) actual0410at50 actual0410at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0410at70 actual0410at80) (fit_append (x:=10) (y:=10) actual0410at90 actual0410at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0410at110 actual0410at120) (fit_append (x:=10) (y:=10) actual0410at130 actual0410at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0410at150 (fit_append (x:=10) (y:=10) actual0410at160 actual0410at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0410at180 actual0410at190) (fit_append (x:=10) (y:=10) actual0410at200 actual0410at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0410at220 actual0410at230) (fit_append (x:=10) (y:=10) actual0410at240 actual0410at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0410at260 actual0410at270) (fit_append (x:=10) (y:=2) actual0410at280 actual0410at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0410
