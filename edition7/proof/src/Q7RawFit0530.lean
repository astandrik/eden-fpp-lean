import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0530

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0530at0 : fitRange 5 3 0 c0530 0 10 = true := by decide +kernel
theorem actual0530at10 : fitRange 5 3 0 c0530 10 10 = true := by decide +kernel
theorem actual0530at20 : fitRange 5 3 0 c0530 20 10 = true := by decide +kernel
theorem actual0530at30 : fitRange 5 3 0 c0530 30 10 = true := by decide +kernel
theorem actual0530at40 : fitRange 5 3 0 c0530 40 10 = true := by decide +kernel
theorem actual0530at50 : fitRange 5 3 0 c0530 50 10 = true := by decide +kernel
theorem actual0530at60 : fitRange 5 3 0 c0530 60 10 = true := by decide +kernel
theorem actual0530at70 : fitRange 5 3 0 c0530 70 10 = true := by decide +kernel
theorem actual0530at80 : fitRange 5 3 0 c0530 80 10 = true := by decide +kernel
theorem actual0530at90 : fitRange 5 3 0 c0530 90 10 = true := by decide +kernel
theorem actual0530at100 : fitRange 5 3 0 c0530 100 10 = true := by decide +kernel
theorem actual0530at110 : fitRange 5 3 0 c0530 110 10 = true := by decide +kernel
theorem actual0530at120 : fitRange 5 3 0 c0530 120 10 = true := by decide +kernel
theorem actual0530at130 : fitRange 5 3 0 c0530 130 10 = true := by decide +kernel
theorem actual0530at140 : fitRange 5 3 0 c0530 140 10 = true := by decide +kernel
theorem actual0530at150 : fitRange 5 3 0 c0530 150 10 = true := by decide +kernel
theorem actual0530at160 : fitRange 5 3 0 c0530 160 10 = true := by decide +kernel
theorem actual0530at170 : fitRange 5 3 0 c0530 170 10 = true := by decide +kernel
theorem actual0530at180 : fitRange 5 3 0 c0530 180 10 = true := by decide +kernel
theorem actual0530at190 : fitRange 5 3 0 c0530 190 10 = true := by decide +kernel
theorem actual0530at200 : fitRange 5 3 0 c0530 200 10 = true := by decide +kernel
theorem actual0530at210 : fitRange 5 3 0 c0530 210 10 = true := by decide +kernel
theorem actual0530at220 : fitRange 5 3 0 c0530 220 10 = true := by decide +kernel
theorem actual0530at230 : fitRange 5 3 0 c0530 230 10 = true := by decide +kernel
theorem actual0530at240 : fitRange 5 3 0 c0530 240 10 = true := by decide +kernel
theorem actual0530at250 : fitRange 5 3 0 c0530 250 10 = true := by decide +kernel
theorem actual0530at260 : fitRange 5 3 0 c0530 260 10 = true := by decide +kernel
theorem actual0530at270 : fitRange 5 3 0 c0530 270 10 = true := by decide +kernel
theorem actual0530at280 : fitRange 5 3 0 c0530 280 10 = true := by decide +kernel
theorem actual0530at290 : fitRange 5 3 0 c0530 290 6 = true := by decide +kernel

theorem fitted0530 : Fitted 5 3 0 c0530 := by
  have h : central 5 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0530at0 (fit_append (x:=10) (y:=10) actual0530at10 actual0530at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0530at30 actual0530at40) (fit_append (x:=10) (y:=10) actual0530at50 actual0530at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0530at70 actual0530at80) (fit_append (x:=10) (y:=10) actual0530at90 actual0530at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0530at110 actual0530at120) (fit_append (x:=10) (y:=10) actual0530at130 actual0530at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0530at150 (fit_append (x:=10) (y:=10) actual0530at160 actual0530at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0530at180 actual0530at190) (fit_append (x:=10) (y:=10) actual0530at200 actual0530at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0530at220 actual0530at230) (fit_append (x:=10) (y:=10) actual0530at240 actual0530at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0530at260 actual0530at270) (fit_append (x:=10) (y:=6) actual0530at280 actual0530at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0530
