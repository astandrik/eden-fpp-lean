import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0621

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0621at0 : fitRange 6 2 1 c0621 0 10 = true := by decide +kernel
theorem actual0621at10 : fitRange 6 2 1 c0621 10 10 = true := by decide +kernel
theorem actual0621at20 : fitRange 6 2 1 c0621 20 10 = true := by decide +kernel
theorem actual0621at30 : fitRange 6 2 1 c0621 30 10 = true := by decide +kernel
theorem actual0621at40 : fitRange 6 2 1 c0621 40 10 = true := by decide +kernel
theorem actual0621at50 : fitRange 6 2 1 c0621 50 10 = true := by decide +kernel
theorem actual0621at60 : fitRange 6 2 1 c0621 60 10 = true := by decide +kernel
theorem actual0621at70 : fitRange 6 2 1 c0621 70 10 = true := by decide +kernel
theorem actual0621at80 : fitRange 6 2 1 c0621 80 10 = true := by decide +kernel
theorem actual0621at90 : fitRange 6 2 1 c0621 90 10 = true := by decide +kernel
theorem actual0621at100 : fitRange 6 2 1 c0621 100 10 = true := by decide +kernel
theorem actual0621at110 : fitRange 6 2 1 c0621 110 10 = true := by decide +kernel
theorem actual0621at120 : fitRange 6 2 1 c0621 120 10 = true := by decide +kernel
theorem actual0621at130 : fitRange 6 2 1 c0621 130 10 = true := by decide +kernel
theorem actual0621at140 : fitRange 6 2 1 c0621 140 10 = true := by decide +kernel
theorem actual0621at150 : fitRange 6 2 1 c0621 150 10 = true := by decide +kernel
theorem actual0621at160 : fitRange 6 2 1 c0621 160 10 = true := by decide +kernel
theorem actual0621at170 : fitRange 6 2 1 c0621 170 10 = true := by decide +kernel
theorem actual0621at180 : fitRange 6 2 1 c0621 180 10 = true := by decide +kernel
theorem actual0621at190 : fitRange 6 2 1 c0621 190 10 = true := by decide +kernel
theorem actual0621at200 : fitRange 6 2 1 c0621 200 10 = true := by decide +kernel
theorem actual0621at210 : fitRange 6 2 1 c0621 210 10 = true := by decide +kernel
theorem actual0621at220 : fitRange 6 2 1 c0621 220 10 = true := by decide +kernel
theorem actual0621at230 : fitRange 6 2 1 c0621 230 10 = true := by decide +kernel
theorem actual0621at240 : fitRange 6 2 1 c0621 240 10 = true := by decide +kernel
theorem actual0621at250 : fitRange 6 2 1 c0621 250 10 = true := by decide +kernel
theorem actual0621at260 : fitRange 6 2 1 c0621 260 10 = true := by decide +kernel
theorem actual0621at270 : fitRange 6 2 1 c0621 270 10 = true := by decide +kernel
theorem actual0621at280 : fitRange 6 2 1 c0621 280 10 = true := by decide +kernel
theorem actual0621at290 : fitRange 6 2 1 c0621 290 10 = true := by decide +kernel

theorem fitted0621 : Fitted 6 2 1 c0621 := by
  have h : central 6 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0621at0 (fit_append (x:=10) (y:=10) actual0621at10 actual0621at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0621at30 actual0621at40) (fit_append (x:=10) (y:=10) actual0621at50 actual0621at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0621at70 actual0621at80) (fit_append (x:=10) (y:=10) actual0621at90 actual0621at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0621at110 actual0621at120) (fit_append (x:=10) (y:=10) actual0621at130 actual0621at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0621at150 (fit_append (x:=10) (y:=10) actual0621at160 actual0621at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0621at180 actual0621at190) (fit_append (x:=10) (y:=10) actual0621at200 actual0621at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0621at220 actual0621at230) (fit_append (x:=10) (y:=10) actual0621at240 actual0621at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0621at260 actual0621at270) (fit_append (x:=10) (y:=10) actual0621at280 actual0621at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0621
