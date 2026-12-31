import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0433

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0433at0 : fitRange 4 3 3 c0433 0 10 = true := by decide +kernel
theorem actual0433at10 : fitRange 4 3 3 c0433 10 10 = true := by decide +kernel
theorem actual0433at20 : fitRange 4 3 3 c0433 20 10 = true := by decide +kernel
theorem actual0433at30 : fitRange 4 3 3 c0433 30 10 = true := by decide +kernel
theorem actual0433at40 : fitRange 4 3 3 c0433 40 10 = true := by decide +kernel
theorem actual0433at50 : fitRange 4 3 3 c0433 50 10 = true := by decide +kernel
theorem actual0433at60 : fitRange 4 3 3 c0433 60 10 = true := by decide +kernel
theorem actual0433at70 : fitRange 4 3 3 c0433 70 10 = true := by decide +kernel
theorem actual0433at80 : fitRange 4 3 3 c0433 80 10 = true := by decide +kernel
theorem actual0433at90 : fitRange 4 3 3 c0433 90 10 = true := by decide +kernel
theorem actual0433at100 : fitRange 4 3 3 c0433 100 10 = true := by decide +kernel
theorem actual0433at110 : fitRange 4 3 3 c0433 110 10 = true := by decide +kernel
theorem actual0433at120 : fitRange 4 3 3 c0433 120 10 = true := by decide +kernel
theorem actual0433at130 : fitRange 4 3 3 c0433 130 10 = true := by decide +kernel
theorem actual0433at140 : fitRange 4 3 3 c0433 140 10 = true := by decide +kernel
theorem actual0433at150 : fitRange 4 3 3 c0433 150 10 = true := by decide +kernel
theorem actual0433at160 : fitRange 4 3 3 c0433 160 10 = true := by decide +kernel
theorem actual0433at170 : fitRange 4 3 3 c0433 170 10 = true := by decide +kernel
theorem actual0433at180 : fitRange 4 3 3 c0433 180 10 = true := by decide +kernel
theorem actual0433at190 : fitRange 4 3 3 c0433 190 10 = true := by decide +kernel
theorem actual0433at200 : fitRange 4 3 3 c0433 200 10 = true := by decide +kernel
theorem actual0433at210 : fitRange 4 3 3 c0433 210 10 = true := by decide +kernel
theorem actual0433at220 : fitRange 4 3 3 c0433 220 10 = true := by decide +kernel
theorem actual0433at230 : fitRange 4 3 3 c0433 230 10 = true := by decide +kernel
theorem actual0433at240 : fitRange 4 3 3 c0433 240 10 = true := by decide +kernel
theorem actual0433at250 : fitRange 4 3 3 c0433 250 10 = true := by decide +kernel
theorem actual0433at260 : fitRange 4 3 3 c0433 260 10 = true := by decide +kernel
theorem actual0433at270 : fitRange 4 3 3 c0433 270 10 = true := by decide +kernel
theorem actual0433at280 : fitRange 4 3 3 c0433 280 10 = true := by decide +kernel
theorem actual0433at290 : fitRange 4 3 3 c0433 290 2 = true := by decide +kernel

theorem fitted0433 : Fitted 4 3 3 c0433 := by
  have h : central 4 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=142) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0433at0 (fit_append (x:=10) (y:=10) actual0433at10 actual0433at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0433at30 actual0433at40) (fit_append (x:=10) (y:=10) actual0433at50 actual0433at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0433at70 actual0433at80) (fit_append (x:=10) (y:=10) actual0433at90 actual0433at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0433at110 actual0433at120) (fit_append (x:=10) (y:=10) actual0433at130 actual0433at140)))) (fit_append (x:=70) (y:=72) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0433at150 (fit_append (x:=10) (y:=10) actual0433at160 actual0433at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0433at180 actual0433at190) (fit_append (x:=10) (y:=10) actual0433at200 actual0433at210))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0433at220 actual0433at230) (fit_append (x:=10) (y:=10) actual0433at240 actual0433at250)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0433at260 actual0433at270) (fit_append (x:=10) (y:=2) actual0433at280 actual0433at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0433
