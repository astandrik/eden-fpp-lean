import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0612

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0612at0 : fitRange 6 1 2 c0612 0 10 = true := by decide +kernel
theorem actual0612at10 : fitRange 6 1 2 c0612 10 10 = true := by decide +kernel
theorem actual0612at20 : fitRange 6 1 2 c0612 20 10 = true := by decide +kernel
theorem actual0612at30 : fitRange 6 1 2 c0612 30 10 = true := by decide +kernel
theorem actual0612at40 : fitRange 6 1 2 c0612 40 10 = true := by decide +kernel
theorem actual0612at50 : fitRange 6 1 2 c0612 50 10 = true := by decide +kernel
theorem actual0612at60 : fitRange 6 1 2 c0612 60 10 = true := by decide +kernel
theorem actual0612at70 : fitRange 6 1 2 c0612 70 10 = true := by decide +kernel
theorem actual0612at80 : fitRange 6 1 2 c0612 80 10 = true := by decide +kernel
theorem actual0612at90 : fitRange 6 1 2 c0612 90 10 = true := by decide +kernel
theorem actual0612at100 : fitRange 6 1 2 c0612 100 10 = true := by decide +kernel
theorem actual0612at110 : fitRange 6 1 2 c0612 110 10 = true := by decide +kernel
theorem actual0612at120 : fitRange 6 1 2 c0612 120 10 = true := by decide +kernel
theorem actual0612at130 : fitRange 6 1 2 c0612 130 10 = true := by decide +kernel
theorem actual0612at140 : fitRange 6 1 2 c0612 140 10 = true := by decide +kernel
theorem actual0612at150 : fitRange 6 1 2 c0612 150 10 = true := by decide +kernel
theorem actual0612at160 : fitRange 6 1 2 c0612 160 10 = true := by decide +kernel
theorem actual0612at170 : fitRange 6 1 2 c0612 170 10 = true := by decide +kernel
theorem actual0612at180 : fitRange 6 1 2 c0612 180 10 = true := by decide +kernel
theorem actual0612at190 : fitRange 6 1 2 c0612 190 10 = true := by decide +kernel
theorem actual0612at200 : fitRange 6 1 2 c0612 200 10 = true := by decide +kernel
theorem actual0612at210 : fitRange 6 1 2 c0612 210 10 = true := by decide +kernel
theorem actual0612at220 : fitRange 6 1 2 c0612 220 10 = true := by decide +kernel
theorem actual0612at230 : fitRange 6 1 2 c0612 230 10 = true := by decide +kernel
theorem actual0612at240 : fitRange 6 1 2 c0612 240 10 = true := by decide +kernel
theorem actual0612at250 : fitRange 6 1 2 c0612 250 10 = true := by decide +kernel
theorem actual0612at260 : fitRange 6 1 2 c0612 260 10 = true := by decide +kernel
theorem actual0612at270 : fitRange 6 1 2 c0612 270 10 = true := by decide +kernel
theorem actual0612at280 : fitRange 6 1 2 c0612 280 10 = true := by decide +kernel
theorem actual0612at290 : fitRange 6 1 2 c0612 290 10 = true := by decide +kernel

theorem fitted0612 : Fitted 6 1 2 c0612 := by
  have h : central 6 1 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0612at0 (fit_append (x:=10) (y:=10) actual0612at10 actual0612at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0612at30 actual0612at40) (fit_append (x:=10) (y:=10) actual0612at50 actual0612at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0612at70 actual0612at80) (fit_append (x:=10) (y:=10) actual0612at90 actual0612at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0612at110 actual0612at120) (fit_append (x:=10) (y:=10) actual0612at130 actual0612at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0612at150 (fit_append (x:=10) (y:=10) actual0612at160 actual0612at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0612at180 actual0612at190) (fit_append (x:=10) (y:=10) actual0612at200 actual0612at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0612at220 actual0612at230) (fit_append (x:=10) (y:=10) actual0612at240 actual0612at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0612at260 actual0612at270) (fit_append (x:=10) (y:=10) actual0612at280 actual0612at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0612
