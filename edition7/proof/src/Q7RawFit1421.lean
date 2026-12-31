import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1421

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1421at0 : fitRange 14 2 1 c1421 0 10 = true := by decide +kernel
theorem actual1421at10 : fitRange 14 2 1 c1421 10 10 = true := by decide +kernel
theorem actual1421at20 : fitRange 14 2 1 c1421 20 10 = true := by decide +kernel
theorem actual1421at30 : fitRange 14 2 1 c1421 30 10 = true := by decide +kernel
theorem actual1421at40 : fitRange 14 2 1 c1421 40 10 = true := by decide +kernel
theorem actual1421at50 : fitRange 14 2 1 c1421 50 10 = true := by decide +kernel
theorem actual1421at60 : fitRange 14 2 1 c1421 60 10 = true := by decide +kernel
theorem actual1421at70 : fitRange 14 2 1 c1421 70 10 = true := by decide +kernel
theorem actual1421at80 : fitRange 14 2 1 c1421 80 10 = true := by decide +kernel
theorem actual1421at90 : fitRange 14 2 1 c1421 90 10 = true := by decide +kernel
theorem actual1421at100 : fitRange 14 2 1 c1421 100 10 = true := by decide +kernel
theorem actual1421at110 : fitRange 14 2 1 c1421 110 10 = true := by decide +kernel
theorem actual1421at120 : fitRange 14 2 1 c1421 120 10 = true := by decide +kernel
theorem actual1421at130 : fitRange 14 2 1 c1421 130 10 = true := by decide +kernel
theorem actual1421at140 : fitRange 14 2 1 c1421 140 10 = true := by decide +kernel
theorem actual1421at150 : fitRange 14 2 1 c1421 150 10 = true := by decide +kernel
theorem actual1421at160 : fitRange 14 2 1 c1421 160 10 = true := by decide +kernel
theorem actual1421at170 : fitRange 14 2 1 c1421 170 10 = true := by decide +kernel
theorem actual1421at180 : fitRange 14 2 1 c1421 180 10 = true := by decide +kernel
theorem actual1421at190 : fitRange 14 2 1 c1421 190 10 = true := by decide +kernel
theorem actual1421at200 : fitRange 14 2 1 c1421 200 10 = true := by decide +kernel
theorem actual1421at210 : fitRange 14 2 1 c1421 210 10 = true := by decide +kernel
theorem actual1421at220 : fitRange 14 2 1 c1421 220 10 = true := by decide +kernel
theorem actual1421at230 : fitRange 14 2 1 c1421 230 10 = true := by decide +kernel
theorem actual1421at240 : fitRange 14 2 1 c1421 240 10 = true := by decide +kernel
theorem actual1421at250 : fitRange 14 2 1 c1421 250 10 = true := by decide +kernel
theorem actual1421at260 : fitRange 14 2 1 c1421 260 10 = true := by decide +kernel
theorem actual1421at270 : fitRange 14 2 1 c1421 270 10 = true := by decide +kernel
theorem actual1421at280 : fitRange 14 2 1 c1421 280 10 = true := by decide +kernel
theorem actual1421at290 : fitRange 14 2 1 c1421 290 10 = true := by decide +kernel
theorem actual1421at300 : fitRange 14 2 1 c1421 300 10 = true := by decide +kernel
theorem actual1421at310 : fitRange 14 2 1 c1421 310 10 = true := by decide +kernel
theorem actual1421at320 : fitRange 14 2 1 c1421 320 10 = true := by decide +kernel
theorem actual1421at330 : fitRange 14 2 1 c1421 330 2 = true := by decide +kernel

theorem fitted1421 : Fitted 14 2 1 c1421 := by
  have h : central 14 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1421at0 actual1421at10) (fit_append (x:=10) (y:=10) actual1421at20 actual1421at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1421at40 actual1421at50) (fit_append (x:=10) (y:=10) actual1421at60 actual1421at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1421at80 actual1421at90) (fit_append (x:=10) (y:=10) actual1421at100 actual1421at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1421at120 actual1421at130) (fit_append (x:=10) (y:=20) actual1421at140 (fit_append (x:=10) (y:=10) actual1421at150 actual1421at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1421at170 actual1421at180) (fit_append (x:=10) (y:=10) actual1421at190 actual1421at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1421at210 actual1421at220) (fit_append (x:=10) (y:=10) actual1421at230 actual1421at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1421at250 actual1421at260) (fit_append (x:=10) (y:=10) actual1421at270 actual1421at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1421at290 actual1421at300) (fit_append (x:=10) (y:=12) actual1421at310 (fit_append (x:=10) (y:=2) actual1421at320 actual1421at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1421
