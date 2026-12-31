import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0531

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0531at0 : fitRange 5 3 1 c0531 0 10 = true := by decide +kernel
theorem actual0531at10 : fitRange 5 3 1 c0531 10 10 = true := by decide +kernel
theorem actual0531at20 : fitRange 5 3 1 c0531 20 10 = true := by decide +kernel
theorem actual0531at30 : fitRange 5 3 1 c0531 30 10 = true := by decide +kernel
theorem actual0531at40 : fitRange 5 3 1 c0531 40 10 = true := by decide +kernel
theorem actual0531at50 : fitRange 5 3 1 c0531 50 10 = true := by decide +kernel
theorem actual0531at60 : fitRange 5 3 1 c0531 60 10 = true := by decide +kernel
theorem actual0531at70 : fitRange 5 3 1 c0531 70 10 = true := by decide +kernel
theorem actual0531at80 : fitRange 5 3 1 c0531 80 10 = true := by decide +kernel
theorem actual0531at90 : fitRange 5 3 1 c0531 90 10 = true := by decide +kernel
theorem actual0531at100 : fitRange 5 3 1 c0531 100 10 = true := by decide +kernel
theorem actual0531at110 : fitRange 5 3 1 c0531 110 10 = true := by decide +kernel
theorem actual0531at120 : fitRange 5 3 1 c0531 120 10 = true := by decide +kernel
theorem actual0531at130 : fitRange 5 3 1 c0531 130 10 = true := by decide +kernel
theorem actual0531at140 : fitRange 5 3 1 c0531 140 10 = true := by decide +kernel
theorem actual0531at150 : fitRange 5 3 1 c0531 150 10 = true := by decide +kernel
theorem actual0531at160 : fitRange 5 3 1 c0531 160 10 = true := by decide +kernel
theorem actual0531at170 : fitRange 5 3 1 c0531 170 10 = true := by decide +kernel
theorem actual0531at180 : fitRange 5 3 1 c0531 180 10 = true := by decide +kernel
theorem actual0531at190 : fitRange 5 3 1 c0531 190 10 = true := by decide +kernel
theorem actual0531at200 : fitRange 5 3 1 c0531 200 10 = true := by decide +kernel
theorem actual0531at210 : fitRange 5 3 1 c0531 210 10 = true := by decide +kernel
theorem actual0531at220 : fitRange 5 3 1 c0531 220 10 = true := by decide +kernel
theorem actual0531at230 : fitRange 5 3 1 c0531 230 10 = true := by decide +kernel
theorem actual0531at240 : fitRange 5 3 1 c0531 240 10 = true := by decide +kernel
theorem actual0531at250 : fitRange 5 3 1 c0531 250 10 = true := by decide +kernel
theorem actual0531at260 : fitRange 5 3 1 c0531 260 10 = true := by decide +kernel
theorem actual0531at270 : fitRange 5 3 1 c0531 270 10 = true := by decide +kernel
theorem actual0531at280 : fitRange 5 3 1 c0531 280 10 = true := by decide +kernel
theorem actual0531at290 : fitRange 5 3 1 c0531 290 6 = true := by decide +kernel

theorem fitted0531 : Fitted 5 3 1 c0531 := by
  have h : central 5 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0531at0 (fit_append (x:=10) (y:=10) actual0531at10 actual0531at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0531at30 actual0531at40) (fit_append (x:=10) (y:=10) actual0531at50 actual0531at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0531at70 actual0531at80) (fit_append (x:=10) (y:=10) actual0531at90 actual0531at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0531at110 actual0531at120) (fit_append (x:=10) (y:=10) actual0531at130 actual0531at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0531at150 (fit_append (x:=10) (y:=10) actual0531at160 actual0531at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0531at180 actual0531at190) (fit_append (x:=10) (y:=10) actual0531at200 actual0531at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0531at220 actual0531at230) (fit_append (x:=10) (y:=10) actual0531at240 actual0531at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0531at260 actual0531at270) (fit_append (x:=10) (y:=6) actual0531at280 actual0531at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0531
