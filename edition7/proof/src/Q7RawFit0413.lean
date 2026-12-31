import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0413

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0413at0 : fitRange 4 1 3 c0413 0 10 = true := by decide +kernel
theorem actual0413at10 : fitRange 4 1 3 c0413 10 10 = true := by decide +kernel
theorem actual0413at20 : fitRange 4 1 3 c0413 20 10 = true := by decide +kernel
theorem actual0413at30 : fitRange 4 1 3 c0413 30 10 = true := by decide +kernel
theorem actual0413at40 : fitRange 4 1 3 c0413 40 10 = true := by decide +kernel
theorem actual0413at50 : fitRange 4 1 3 c0413 50 10 = true := by decide +kernel
theorem actual0413at60 : fitRange 4 1 3 c0413 60 10 = true := by decide +kernel
theorem actual0413at70 : fitRange 4 1 3 c0413 70 10 = true := by decide +kernel
theorem actual0413at80 : fitRange 4 1 3 c0413 80 10 = true := by decide +kernel
theorem actual0413at90 : fitRange 4 1 3 c0413 90 10 = true := by decide +kernel
theorem actual0413at100 : fitRange 4 1 3 c0413 100 10 = true := by decide +kernel
theorem actual0413at110 : fitRange 4 1 3 c0413 110 10 = true := by decide +kernel
theorem actual0413at120 : fitRange 4 1 3 c0413 120 10 = true := by decide +kernel
theorem actual0413at130 : fitRange 4 1 3 c0413 130 10 = true := by decide +kernel
theorem actual0413at140 : fitRange 4 1 3 c0413 140 10 = true := by decide +kernel
theorem actual0413at150 : fitRange 4 1 3 c0413 150 10 = true := by decide +kernel
theorem actual0413at160 : fitRange 4 1 3 c0413 160 10 = true := by decide +kernel
theorem actual0413at170 : fitRange 4 1 3 c0413 170 10 = true := by decide +kernel
theorem actual0413at180 : fitRange 4 1 3 c0413 180 10 = true := by decide +kernel
theorem actual0413at190 : fitRange 4 1 3 c0413 190 10 = true := by decide +kernel
theorem actual0413at200 : fitRange 4 1 3 c0413 200 10 = true := by decide +kernel
theorem actual0413at210 : fitRange 4 1 3 c0413 210 10 = true := by decide +kernel
theorem actual0413at220 : fitRange 4 1 3 c0413 220 10 = true := by decide +kernel
theorem actual0413at230 : fitRange 4 1 3 c0413 230 10 = true := by decide +kernel
theorem actual0413at240 : fitRange 4 1 3 c0413 240 10 = true := by decide +kernel
theorem actual0413at250 : fitRange 4 1 3 c0413 250 10 = true := by decide +kernel
theorem actual0413at260 : fitRange 4 1 3 c0413 260 10 = true := by decide +kernel
theorem actual0413at270 : fitRange 4 1 3 c0413 270 10 = true := by decide +kernel
theorem actual0413at280 : fitRange 4 1 3 c0413 280 10 = true := by decide +kernel
theorem actual0413at290 : fitRange 4 1 3 c0413 290 2 = true := by decide +kernel

theorem fitted0413 : Fitted 4 1 3 c0413 := by
  have h : central 4 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0413at0 (fit_append (x:=10) (y:=10) actual0413at10 actual0413at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0413at30 actual0413at40) (fit_append (x:=10) (y:=10) actual0413at50 actual0413at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0413at70 actual0413at80) (fit_append (x:=10) (y:=10) actual0413at90 actual0413at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0413at110 actual0413at120) (fit_append (x:=10) (y:=10) actual0413at130 actual0413at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0413at150 (fit_append (x:=10) (y:=10) actual0413at160 actual0413at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0413at180 actual0413at190) (fit_append (x:=10) (y:=10) actual0413at200 actual0413at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0413at220 actual0413at230) (fit_append (x:=10) (y:=10) actual0413at240 actual0413at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0413at260 actual0413at270) (fit_append (x:=10) (y:=2) actual0413at280 actual0413at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0413
