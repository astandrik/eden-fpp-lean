import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0603

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0603at0 : fitRange 6 0 3 c0603 0 10 = true := by decide +kernel
theorem actual0603at10 : fitRange 6 0 3 c0603 10 10 = true := by decide +kernel
theorem actual0603at20 : fitRange 6 0 3 c0603 20 10 = true := by decide +kernel
theorem actual0603at30 : fitRange 6 0 3 c0603 30 10 = true := by decide +kernel
theorem actual0603at40 : fitRange 6 0 3 c0603 40 10 = true := by decide +kernel
theorem actual0603at50 : fitRange 6 0 3 c0603 50 10 = true := by decide +kernel
theorem actual0603at60 : fitRange 6 0 3 c0603 60 10 = true := by decide +kernel
theorem actual0603at70 : fitRange 6 0 3 c0603 70 10 = true := by decide +kernel
theorem actual0603at80 : fitRange 6 0 3 c0603 80 10 = true := by decide +kernel
theorem actual0603at90 : fitRange 6 0 3 c0603 90 10 = true := by decide +kernel
theorem actual0603at100 : fitRange 6 0 3 c0603 100 10 = true := by decide +kernel
theorem actual0603at110 : fitRange 6 0 3 c0603 110 10 = true := by decide +kernel
theorem actual0603at120 : fitRange 6 0 3 c0603 120 10 = true := by decide +kernel
theorem actual0603at130 : fitRange 6 0 3 c0603 130 10 = true := by decide +kernel
theorem actual0603at140 : fitRange 6 0 3 c0603 140 10 = true := by decide +kernel
theorem actual0603at150 : fitRange 6 0 3 c0603 150 10 = true := by decide +kernel
theorem actual0603at160 : fitRange 6 0 3 c0603 160 10 = true := by decide +kernel
theorem actual0603at170 : fitRange 6 0 3 c0603 170 10 = true := by decide +kernel
theorem actual0603at180 : fitRange 6 0 3 c0603 180 10 = true := by decide +kernel
theorem actual0603at190 : fitRange 6 0 3 c0603 190 10 = true := by decide +kernel
theorem actual0603at200 : fitRange 6 0 3 c0603 200 10 = true := by decide +kernel
theorem actual0603at210 : fitRange 6 0 3 c0603 210 10 = true := by decide +kernel
theorem actual0603at220 : fitRange 6 0 3 c0603 220 10 = true := by decide +kernel
theorem actual0603at230 : fitRange 6 0 3 c0603 230 10 = true := by decide +kernel
theorem actual0603at240 : fitRange 6 0 3 c0603 240 10 = true := by decide +kernel
theorem actual0603at250 : fitRange 6 0 3 c0603 250 10 = true := by decide +kernel
theorem actual0603at260 : fitRange 6 0 3 c0603 260 10 = true := by decide +kernel
theorem actual0603at270 : fitRange 6 0 3 c0603 270 10 = true := by decide +kernel
theorem actual0603at280 : fitRange 6 0 3 c0603 280 10 = true := by decide +kernel
theorem actual0603at290 : fitRange 6 0 3 c0603 290 10 = true := by decide +kernel

theorem fitted0603 : Fitted 6 0 3 c0603 := by
  have h : central 6 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0603at0 (fit_append (x:=10) (y:=10) actual0603at10 actual0603at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0603at30 actual0603at40) (fit_append (x:=10) (y:=10) actual0603at50 actual0603at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0603at70 actual0603at80) (fit_append (x:=10) (y:=10) actual0603at90 actual0603at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0603at110 actual0603at120) (fit_append (x:=10) (y:=10) actual0603at130 actual0603at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0603at150 (fit_append (x:=10) (y:=10) actual0603at160 actual0603at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0603at180 actual0603at190) (fit_append (x:=10) (y:=10) actual0603at200 actual0603at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0603at220 actual0603at230) (fit_append (x:=10) (y:=10) actual0603at240 actual0603at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0603at260 actual0603at270) (fit_append (x:=10) (y:=10) actual0603at280 actual0603at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0603
