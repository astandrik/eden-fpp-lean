import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0532

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0532at0 : fitRange 5 3 2 c0532 0 10 = true := by decide +kernel
theorem actual0532at10 : fitRange 5 3 2 c0532 10 10 = true := by decide +kernel
theorem actual0532at20 : fitRange 5 3 2 c0532 20 10 = true := by decide +kernel
theorem actual0532at30 : fitRange 5 3 2 c0532 30 10 = true := by decide +kernel
theorem actual0532at40 : fitRange 5 3 2 c0532 40 10 = true := by decide +kernel
theorem actual0532at50 : fitRange 5 3 2 c0532 50 10 = true := by decide +kernel
theorem actual0532at60 : fitRange 5 3 2 c0532 60 10 = true := by decide +kernel
theorem actual0532at70 : fitRange 5 3 2 c0532 70 10 = true := by decide +kernel
theorem actual0532at80 : fitRange 5 3 2 c0532 80 10 = true := by decide +kernel
theorem actual0532at90 : fitRange 5 3 2 c0532 90 10 = true := by decide +kernel
theorem actual0532at100 : fitRange 5 3 2 c0532 100 10 = true := by decide +kernel
theorem actual0532at110 : fitRange 5 3 2 c0532 110 10 = true := by decide +kernel
theorem actual0532at120 : fitRange 5 3 2 c0532 120 10 = true := by decide +kernel
theorem actual0532at130 : fitRange 5 3 2 c0532 130 10 = true := by decide +kernel
theorem actual0532at140 : fitRange 5 3 2 c0532 140 10 = true := by decide +kernel
theorem actual0532at150 : fitRange 5 3 2 c0532 150 10 = true := by decide +kernel
theorem actual0532at160 : fitRange 5 3 2 c0532 160 10 = true := by decide +kernel
theorem actual0532at170 : fitRange 5 3 2 c0532 170 10 = true := by decide +kernel
theorem actual0532at180 : fitRange 5 3 2 c0532 180 10 = true := by decide +kernel
theorem actual0532at190 : fitRange 5 3 2 c0532 190 10 = true := by decide +kernel
theorem actual0532at200 : fitRange 5 3 2 c0532 200 10 = true := by decide +kernel
theorem actual0532at210 : fitRange 5 3 2 c0532 210 10 = true := by decide +kernel
theorem actual0532at220 : fitRange 5 3 2 c0532 220 10 = true := by decide +kernel
theorem actual0532at230 : fitRange 5 3 2 c0532 230 10 = true := by decide +kernel
theorem actual0532at240 : fitRange 5 3 2 c0532 240 10 = true := by decide +kernel
theorem actual0532at250 : fitRange 5 3 2 c0532 250 10 = true := by decide +kernel
theorem actual0532at260 : fitRange 5 3 2 c0532 260 10 = true := by decide +kernel
theorem actual0532at270 : fitRange 5 3 2 c0532 270 10 = true := by decide +kernel
theorem actual0532at280 : fitRange 5 3 2 c0532 280 10 = true := by decide +kernel
theorem actual0532at290 : fitRange 5 3 2 c0532 290 6 = true := by decide +kernel

theorem fitted0532 : Fitted 5 3 2 c0532 := by
  have h : central 5 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0532at0 (fit_append (x:=10) (y:=10) actual0532at10 actual0532at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0532at30 actual0532at40) (fit_append (x:=10) (y:=10) actual0532at50 actual0532at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0532at70 actual0532at80) (fit_append (x:=10) (y:=10) actual0532at90 actual0532at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0532at110 actual0532at120) (fit_append (x:=10) (y:=10) actual0532at130 actual0532at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0532at150 (fit_append (x:=10) (y:=10) actual0532at160 actual0532at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0532at180 actual0532at190) (fit_append (x:=10) (y:=10) actual0532at200 actual0532at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0532at220 actual0532at230) (fit_append (x:=10) (y:=10) actual0532at240 actual0532at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0532at260 actual0532at270) (fit_append (x:=10) (y:=6) actual0532at280 actual0532at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0532
