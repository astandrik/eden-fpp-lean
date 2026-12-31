import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0611

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0611at0 : fitRange 6 1 1 c0611 0 10 = true := by decide +kernel
theorem actual0611at10 : fitRange 6 1 1 c0611 10 10 = true := by decide +kernel
theorem actual0611at20 : fitRange 6 1 1 c0611 20 10 = true := by decide +kernel
theorem actual0611at30 : fitRange 6 1 1 c0611 30 10 = true := by decide +kernel
theorem actual0611at40 : fitRange 6 1 1 c0611 40 10 = true := by decide +kernel
theorem actual0611at50 : fitRange 6 1 1 c0611 50 10 = true := by decide +kernel
theorem actual0611at60 : fitRange 6 1 1 c0611 60 10 = true := by decide +kernel
theorem actual0611at70 : fitRange 6 1 1 c0611 70 10 = true := by decide +kernel
theorem actual0611at80 : fitRange 6 1 1 c0611 80 10 = true := by decide +kernel
theorem actual0611at90 : fitRange 6 1 1 c0611 90 10 = true := by decide +kernel
theorem actual0611at100 : fitRange 6 1 1 c0611 100 10 = true := by decide +kernel
theorem actual0611at110 : fitRange 6 1 1 c0611 110 10 = true := by decide +kernel
theorem actual0611at120 : fitRange 6 1 1 c0611 120 10 = true := by decide +kernel
theorem actual0611at130 : fitRange 6 1 1 c0611 130 10 = true := by decide +kernel
theorem actual0611at140 : fitRange 6 1 1 c0611 140 10 = true := by decide +kernel
theorem actual0611at150 : fitRange 6 1 1 c0611 150 10 = true := by decide +kernel
theorem actual0611at160 : fitRange 6 1 1 c0611 160 10 = true := by decide +kernel
theorem actual0611at170 : fitRange 6 1 1 c0611 170 10 = true := by decide +kernel
theorem actual0611at180 : fitRange 6 1 1 c0611 180 10 = true := by decide +kernel
theorem actual0611at190 : fitRange 6 1 1 c0611 190 10 = true := by decide +kernel
theorem actual0611at200 : fitRange 6 1 1 c0611 200 10 = true := by decide +kernel
theorem actual0611at210 : fitRange 6 1 1 c0611 210 10 = true := by decide +kernel
theorem actual0611at220 : fitRange 6 1 1 c0611 220 10 = true := by decide +kernel
theorem actual0611at230 : fitRange 6 1 1 c0611 230 10 = true := by decide +kernel
theorem actual0611at240 : fitRange 6 1 1 c0611 240 10 = true := by decide +kernel
theorem actual0611at250 : fitRange 6 1 1 c0611 250 10 = true := by decide +kernel
theorem actual0611at260 : fitRange 6 1 1 c0611 260 10 = true := by decide +kernel
theorem actual0611at270 : fitRange 6 1 1 c0611 270 10 = true := by decide +kernel
theorem actual0611at280 : fitRange 6 1 1 c0611 280 10 = true := by decide +kernel
theorem actual0611at290 : fitRange 6 1 1 c0611 290 10 = true := by decide +kernel

theorem fitted0611 : Fitted 6 1 1 c0611 := by
  have h : central 6 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0611at0 (fit_append (x:=10) (y:=10) actual0611at10 actual0611at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0611at30 actual0611at40) (fit_append (x:=10) (y:=10) actual0611at50 actual0611at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0611at70 actual0611at80) (fit_append (x:=10) (y:=10) actual0611at90 actual0611at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0611at110 actual0611at120) (fit_append (x:=10) (y:=10) actual0611at130 actual0611at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0611at150 (fit_append (x:=10) (y:=10) actual0611at160 actual0611at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0611at180 actual0611at190) (fit_append (x:=10) (y:=10) actual0611at200 actual0611at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0611at220 actual0611at230) (fit_append (x:=10) (y:=10) actual0611at240 actual0611at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0611at260 actual0611at270) (fit_append (x:=10) (y:=10) actual0611at280 actual0611at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0611
