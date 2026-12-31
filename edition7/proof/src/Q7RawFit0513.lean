import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0513

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0513at0 : fitRange 5 1 3 c0513 0 10 = true := by decide +kernel
theorem actual0513at10 : fitRange 5 1 3 c0513 10 10 = true := by decide +kernel
theorem actual0513at20 : fitRange 5 1 3 c0513 20 10 = true := by decide +kernel
theorem actual0513at30 : fitRange 5 1 3 c0513 30 10 = true := by decide +kernel
theorem actual0513at40 : fitRange 5 1 3 c0513 40 10 = true := by decide +kernel
theorem actual0513at50 : fitRange 5 1 3 c0513 50 10 = true := by decide +kernel
theorem actual0513at60 : fitRange 5 1 3 c0513 60 10 = true := by decide +kernel
theorem actual0513at70 : fitRange 5 1 3 c0513 70 10 = true := by decide +kernel
theorem actual0513at80 : fitRange 5 1 3 c0513 80 10 = true := by decide +kernel
theorem actual0513at90 : fitRange 5 1 3 c0513 90 10 = true := by decide +kernel
theorem actual0513at100 : fitRange 5 1 3 c0513 100 10 = true := by decide +kernel
theorem actual0513at110 : fitRange 5 1 3 c0513 110 10 = true := by decide +kernel
theorem actual0513at120 : fitRange 5 1 3 c0513 120 10 = true := by decide +kernel
theorem actual0513at130 : fitRange 5 1 3 c0513 130 10 = true := by decide +kernel
theorem actual0513at140 : fitRange 5 1 3 c0513 140 10 = true := by decide +kernel
theorem actual0513at150 : fitRange 5 1 3 c0513 150 10 = true := by decide +kernel
theorem actual0513at160 : fitRange 5 1 3 c0513 160 10 = true := by decide +kernel
theorem actual0513at170 : fitRange 5 1 3 c0513 170 10 = true := by decide +kernel
theorem actual0513at180 : fitRange 5 1 3 c0513 180 10 = true := by decide +kernel
theorem actual0513at190 : fitRange 5 1 3 c0513 190 10 = true := by decide +kernel
theorem actual0513at200 : fitRange 5 1 3 c0513 200 10 = true := by decide +kernel
theorem actual0513at210 : fitRange 5 1 3 c0513 210 10 = true := by decide +kernel
theorem actual0513at220 : fitRange 5 1 3 c0513 220 10 = true := by decide +kernel
theorem actual0513at230 : fitRange 5 1 3 c0513 230 10 = true := by decide +kernel
theorem actual0513at240 : fitRange 5 1 3 c0513 240 10 = true := by decide +kernel
theorem actual0513at250 : fitRange 5 1 3 c0513 250 10 = true := by decide +kernel
theorem actual0513at260 : fitRange 5 1 3 c0513 260 10 = true := by decide +kernel
theorem actual0513at270 : fitRange 5 1 3 c0513 270 10 = true := by decide +kernel
theorem actual0513at280 : fitRange 5 1 3 c0513 280 10 = true := by decide +kernel
theorem actual0513at290 : fitRange 5 1 3 c0513 290 6 = true := by decide +kernel

theorem fitted0513 : Fitted 5 1 3 c0513 := by
  have h : central 5 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0513at0 (fit_append (x:=10) (y:=10) actual0513at10 actual0513at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0513at30 actual0513at40) (fit_append (x:=10) (y:=10) actual0513at50 actual0513at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0513at70 actual0513at80) (fit_append (x:=10) (y:=10) actual0513at90 actual0513at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0513at110 actual0513at120) (fit_append (x:=10) (y:=10) actual0513at130 actual0513at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0513at150 (fit_append (x:=10) (y:=10) actual0513at160 actual0513at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0513at180 actual0513at190) (fit_append (x:=10) (y:=10) actual0513at200 actual0513at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0513at220 actual0513at230) (fit_append (x:=10) (y:=10) actual0513at240 actual0513at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0513at260 actual0513at270) (fit_append (x:=10) (y:=6) actual0513at280 actual0513at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0513
