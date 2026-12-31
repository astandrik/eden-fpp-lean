import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0500

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0500at0 : fitRange 5 0 0 c0500 0 10 = true := by decide +kernel
theorem actual0500at10 : fitRange 5 0 0 c0500 10 10 = true := by decide +kernel
theorem actual0500at20 : fitRange 5 0 0 c0500 20 10 = true := by decide +kernel
theorem actual0500at30 : fitRange 5 0 0 c0500 30 10 = true := by decide +kernel
theorem actual0500at40 : fitRange 5 0 0 c0500 40 10 = true := by decide +kernel
theorem actual0500at50 : fitRange 5 0 0 c0500 50 10 = true := by decide +kernel
theorem actual0500at60 : fitRange 5 0 0 c0500 60 10 = true := by decide +kernel
theorem actual0500at70 : fitRange 5 0 0 c0500 70 10 = true := by decide +kernel
theorem actual0500at80 : fitRange 5 0 0 c0500 80 10 = true := by decide +kernel
theorem actual0500at90 : fitRange 5 0 0 c0500 90 10 = true := by decide +kernel
theorem actual0500at100 : fitRange 5 0 0 c0500 100 10 = true := by decide +kernel
theorem actual0500at110 : fitRange 5 0 0 c0500 110 10 = true := by decide +kernel
theorem actual0500at120 : fitRange 5 0 0 c0500 120 10 = true := by decide +kernel
theorem actual0500at130 : fitRange 5 0 0 c0500 130 10 = true := by decide +kernel
theorem actual0500at140 : fitRange 5 0 0 c0500 140 10 = true := by decide +kernel
theorem actual0500at150 : fitRange 5 0 0 c0500 150 10 = true := by decide +kernel
theorem actual0500at160 : fitRange 5 0 0 c0500 160 10 = true := by decide +kernel
theorem actual0500at170 : fitRange 5 0 0 c0500 170 10 = true := by decide +kernel
theorem actual0500at180 : fitRange 5 0 0 c0500 180 10 = true := by decide +kernel
theorem actual0500at190 : fitRange 5 0 0 c0500 190 10 = true := by decide +kernel
theorem actual0500at200 : fitRange 5 0 0 c0500 200 10 = true := by decide +kernel
theorem actual0500at210 : fitRange 5 0 0 c0500 210 10 = true := by decide +kernel
theorem actual0500at220 : fitRange 5 0 0 c0500 220 10 = true := by decide +kernel
theorem actual0500at230 : fitRange 5 0 0 c0500 230 10 = true := by decide +kernel
theorem actual0500at240 : fitRange 5 0 0 c0500 240 10 = true := by decide +kernel
theorem actual0500at250 : fitRange 5 0 0 c0500 250 10 = true := by decide +kernel
theorem actual0500at260 : fitRange 5 0 0 c0500 260 10 = true := by decide +kernel
theorem actual0500at270 : fitRange 5 0 0 c0500 270 10 = true := by decide +kernel
theorem actual0500at280 : fitRange 5 0 0 c0500 280 10 = true := by decide +kernel
theorem actual0500at290 : fitRange 5 0 0 c0500 290 6 = true := by decide +kernel

theorem fitted0500 : Fitted 5 0 0 c0500 := by
  have h : central 5 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0500at0 (fit_append (x:=10) (y:=10) actual0500at10 actual0500at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0500at30 actual0500at40) (fit_append (x:=10) (y:=10) actual0500at50 actual0500at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0500at70 actual0500at80) (fit_append (x:=10) (y:=10) actual0500at90 actual0500at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0500at110 actual0500at120) (fit_append (x:=10) (y:=10) actual0500at130 actual0500at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0500at150 (fit_append (x:=10) (y:=10) actual0500at160 actual0500at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0500at180 actual0500at190) (fit_append (x:=10) (y:=10) actual0500at200 actual0500at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0500at220 actual0500at230) (fit_append (x:=10) (y:=10) actual0500at240 actual0500at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0500at260 actual0500at270) (fit_append (x:=10) (y:=6) actual0500at280 actual0500at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0500
