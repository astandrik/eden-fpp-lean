import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0632

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0632at0 : fitRange 6 3 2 c0632 0 10 = true := by decide +kernel
theorem actual0632at10 : fitRange 6 3 2 c0632 10 10 = true := by decide +kernel
theorem actual0632at20 : fitRange 6 3 2 c0632 20 10 = true := by decide +kernel
theorem actual0632at30 : fitRange 6 3 2 c0632 30 10 = true := by decide +kernel
theorem actual0632at40 : fitRange 6 3 2 c0632 40 10 = true := by decide +kernel
theorem actual0632at50 : fitRange 6 3 2 c0632 50 10 = true := by decide +kernel
theorem actual0632at60 : fitRange 6 3 2 c0632 60 10 = true := by decide +kernel
theorem actual0632at70 : fitRange 6 3 2 c0632 70 10 = true := by decide +kernel
theorem actual0632at80 : fitRange 6 3 2 c0632 80 10 = true := by decide +kernel
theorem actual0632at90 : fitRange 6 3 2 c0632 90 10 = true := by decide +kernel
theorem actual0632at100 : fitRange 6 3 2 c0632 100 10 = true := by decide +kernel
theorem actual0632at110 : fitRange 6 3 2 c0632 110 10 = true := by decide +kernel
theorem actual0632at120 : fitRange 6 3 2 c0632 120 10 = true := by decide +kernel
theorem actual0632at130 : fitRange 6 3 2 c0632 130 10 = true := by decide +kernel
theorem actual0632at140 : fitRange 6 3 2 c0632 140 10 = true := by decide +kernel
theorem actual0632at150 : fitRange 6 3 2 c0632 150 10 = true := by decide +kernel
theorem actual0632at160 : fitRange 6 3 2 c0632 160 10 = true := by decide +kernel
theorem actual0632at170 : fitRange 6 3 2 c0632 170 10 = true := by decide +kernel
theorem actual0632at180 : fitRange 6 3 2 c0632 180 10 = true := by decide +kernel
theorem actual0632at190 : fitRange 6 3 2 c0632 190 10 = true := by decide +kernel
theorem actual0632at200 : fitRange 6 3 2 c0632 200 10 = true := by decide +kernel
theorem actual0632at210 : fitRange 6 3 2 c0632 210 10 = true := by decide +kernel
theorem actual0632at220 : fitRange 6 3 2 c0632 220 10 = true := by decide +kernel
theorem actual0632at230 : fitRange 6 3 2 c0632 230 10 = true := by decide +kernel
theorem actual0632at240 : fitRange 6 3 2 c0632 240 10 = true := by decide +kernel
theorem actual0632at250 : fitRange 6 3 2 c0632 250 10 = true := by decide +kernel
theorem actual0632at260 : fitRange 6 3 2 c0632 260 10 = true := by decide +kernel
theorem actual0632at270 : fitRange 6 3 2 c0632 270 10 = true := by decide +kernel
theorem actual0632at280 : fitRange 6 3 2 c0632 280 10 = true := by decide +kernel
theorem actual0632at290 : fitRange 6 3 2 c0632 290 10 = true := by decide +kernel

theorem fitted0632 : Fitted 6 3 2 c0632 := by
  have h : central 6 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0632at0 (fit_append (x:=10) (y:=10) actual0632at10 actual0632at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0632at30 actual0632at40) (fit_append (x:=10) (y:=10) actual0632at50 actual0632at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0632at70 actual0632at80) (fit_append (x:=10) (y:=10) actual0632at90 actual0632at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0632at110 actual0632at120) (fit_append (x:=10) (y:=10) actual0632at130 actual0632at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0632at150 (fit_append (x:=10) (y:=10) actual0632at160 actual0632at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0632at180 actual0632at190) (fit_append (x:=10) (y:=10) actual0632at200 actual0632at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0632at220 actual0632at230) (fit_append (x:=10) (y:=10) actual0632at240 actual0632at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0632at260 actual0632at270) (fit_append (x:=10) (y:=10) actual0632at280 actual0632at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0632
