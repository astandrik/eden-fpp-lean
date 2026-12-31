import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1420

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1420at0 : fitRange 14 2 0 c1420 0 10 = true := by decide +kernel
theorem actual1420at10 : fitRange 14 2 0 c1420 10 10 = true := by decide +kernel
theorem actual1420at20 : fitRange 14 2 0 c1420 20 10 = true := by decide +kernel
theorem actual1420at30 : fitRange 14 2 0 c1420 30 10 = true := by decide +kernel
theorem actual1420at40 : fitRange 14 2 0 c1420 40 10 = true := by decide +kernel
theorem actual1420at50 : fitRange 14 2 0 c1420 50 10 = true := by decide +kernel
theorem actual1420at60 : fitRange 14 2 0 c1420 60 10 = true := by decide +kernel
theorem actual1420at70 : fitRange 14 2 0 c1420 70 10 = true := by decide +kernel
theorem actual1420at80 : fitRange 14 2 0 c1420 80 10 = true := by decide +kernel
theorem actual1420at90 : fitRange 14 2 0 c1420 90 10 = true := by decide +kernel
theorem actual1420at100 : fitRange 14 2 0 c1420 100 10 = true := by decide +kernel
theorem actual1420at110 : fitRange 14 2 0 c1420 110 10 = true := by decide +kernel
theorem actual1420at120 : fitRange 14 2 0 c1420 120 10 = true := by decide +kernel
theorem actual1420at130 : fitRange 14 2 0 c1420 130 10 = true := by decide +kernel
theorem actual1420at140 : fitRange 14 2 0 c1420 140 10 = true := by decide +kernel
theorem actual1420at150 : fitRange 14 2 0 c1420 150 10 = true := by decide +kernel
theorem actual1420at160 : fitRange 14 2 0 c1420 160 10 = true := by decide +kernel
theorem actual1420at170 : fitRange 14 2 0 c1420 170 10 = true := by decide +kernel
theorem actual1420at180 : fitRange 14 2 0 c1420 180 10 = true := by decide +kernel
theorem actual1420at190 : fitRange 14 2 0 c1420 190 10 = true := by decide +kernel
theorem actual1420at200 : fitRange 14 2 0 c1420 200 10 = true := by decide +kernel
theorem actual1420at210 : fitRange 14 2 0 c1420 210 10 = true := by decide +kernel
theorem actual1420at220 : fitRange 14 2 0 c1420 220 10 = true := by decide +kernel
theorem actual1420at230 : fitRange 14 2 0 c1420 230 10 = true := by decide +kernel
theorem actual1420at240 : fitRange 14 2 0 c1420 240 10 = true := by decide +kernel
theorem actual1420at250 : fitRange 14 2 0 c1420 250 10 = true := by decide +kernel
theorem actual1420at260 : fitRange 14 2 0 c1420 260 10 = true := by decide +kernel
theorem actual1420at270 : fitRange 14 2 0 c1420 270 10 = true := by decide +kernel
theorem actual1420at280 : fitRange 14 2 0 c1420 280 10 = true := by decide +kernel
theorem actual1420at290 : fitRange 14 2 0 c1420 290 10 = true := by decide +kernel
theorem actual1420at300 : fitRange 14 2 0 c1420 300 10 = true := by decide +kernel
theorem actual1420at310 : fitRange 14 2 0 c1420 310 10 = true := by decide +kernel
theorem actual1420at320 : fitRange 14 2 0 c1420 320 10 = true := by decide +kernel
theorem actual1420at330 : fitRange 14 2 0 c1420 330 2 = true := by decide +kernel

theorem fitted1420 : Fitted 14 2 0 c1420 := by
  have h : central 14 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1420at0 actual1420at10) (fit_append (x:=10) (y:=10) actual1420at20 actual1420at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1420at40 actual1420at50) (fit_append (x:=10) (y:=10) actual1420at60 actual1420at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1420at80 actual1420at90) (fit_append (x:=10) (y:=10) actual1420at100 actual1420at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1420at120 actual1420at130) (fit_append (x:=10) (y:=20) actual1420at140 (fit_append (x:=10) (y:=10) actual1420at150 actual1420at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1420at170 actual1420at180) (fit_append (x:=10) (y:=10) actual1420at190 actual1420at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1420at210 actual1420at220) (fit_append (x:=10) (y:=10) actual1420at230 actual1420at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1420at250 actual1420at260) (fit_append (x:=10) (y:=10) actual1420at270 actual1420at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1420at290 actual1420at300) (fit_append (x:=10) (y:=12) actual1420at310 (fit_append (x:=10) (y:=2) actual1420at320 actual1420at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1420
