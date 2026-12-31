import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0411

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0411at0 : fitRange 4 1 1 c0411 0 10 = true := by decide +kernel
theorem actual0411at10 : fitRange 4 1 1 c0411 10 10 = true := by decide +kernel
theorem actual0411at20 : fitRange 4 1 1 c0411 20 10 = true := by decide +kernel
theorem actual0411at30 : fitRange 4 1 1 c0411 30 10 = true := by decide +kernel
theorem actual0411at40 : fitRange 4 1 1 c0411 40 10 = true := by decide +kernel
theorem actual0411at50 : fitRange 4 1 1 c0411 50 10 = true := by decide +kernel
theorem actual0411at60 : fitRange 4 1 1 c0411 60 10 = true := by decide +kernel
theorem actual0411at70 : fitRange 4 1 1 c0411 70 10 = true := by decide +kernel
theorem actual0411at80 : fitRange 4 1 1 c0411 80 10 = true := by decide +kernel
theorem actual0411at90 : fitRange 4 1 1 c0411 90 10 = true := by decide +kernel
theorem actual0411at100 : fitRange 4 1 1 c0411 100 10 = true := by decide +kernel
theorem actual0411at110 : fitRange 4 1 1 c0411 110 10 = true := by decide +kernel
theorem actual0411at120 : fitRange 4 1 1 c0411 120 10 = true := by decide +kernel
theorem actual0411at130 : fitRange 4 1 1 c0411 130 10 = true := by decide +kernel
theorem actual0411at140 : fitRange 4 1 1 c0411 140 10 = true := by decide +kernel
theorem actual0411at150 : fitRange 4 1 1 c0411 150 10 = true := by decide +kernel
theorem actual0411at160 : fitRange 4 1 1 c0411 160 10 = true := by decide +kernel
theorem actual0411at170 : fitRange 4 1 1 c0411 170 10 = true := by decide +kernel
theorem actual0411at180 : fitRange 4 1 1 c0411 180 10 = true := by decide +kernel
theorem actual0411at190 : fitRange 4 1 1 c0411 190 10 = true := by decide +kernel
theorem actual0411at200 : fitRange 4 1 1 c0411 200 10 = true := by decide +kernel
theorem actual0411at210 : fitRange 4 1 1 c0411 210 10 = true := by decide +kernel
theorem actual0411at220 : fitRange 4 1 1 c0411 220 10 = true := by decide +kernel
theorem actual0411at230 : fitRange 4 1 1 c0411 230 10 = true := by decide +kernel
theorem actual0411at240 : fitRange 4 1 1 c0411 240 10 = true := by decide +kernel
theorem actual0411at250 : fitRange 4 1 1 c0411 250 10 = true := by decide +kernel
theorem actual0411at260 : fitRange 4 1 1 c0411 260 10 = true := by decide +kernel
theorem actual0411at270 : fitRange 4 1 1 c0411 270 10 = true := by decide +kernel
theorem actual0411at280 : fitRange 4 1 1 c0411 280 10 = true := by decide +kernel
theorem actual0411at290 : fitRange 4 1 1 c0411 290 2 = true := by decide +kernel

theorem fitted0411 : Fitted 4 1 1 c0411 := by
  have h : central 4 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0411at0 (fit_append (x:=10) (y:=10) actual0411at10 actual0411at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0411at30 actual0411at40) (fit_append (x:=10) (y:=10) actual0411at50 actual0411at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0411at70 actual0411at80) (fit_append (x:=10) (y:=10) actual0411at90 actual0411at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0411at110 actual0411at120) (fit_append (x:=10) (y:=10) actual0411at130 actual0411at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0411at150 (fit_append (x:=10) (y:=10) actual0411at160 actual0411at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0411at180 actual0411at190) (fit_append (x:=10) (y:=10) actual0411at200 actual0411at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0411at220 actual0411at230) (fit_append (x:=10) (y:=10) actual0411at240 actual0411at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0411at260 actual0411at270) (fit_append (x:=10) (y:=2) actual0411at280 actual0411at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0411
