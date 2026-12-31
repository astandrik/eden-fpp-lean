import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1432

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1432at0 : fitRange 14 3 2 c1432 0 10 = true := by decide +kernel
theorem actual1432at10 : fitRange 14 3 2 c1432 10 10 = true := by decide +kernel
theorem actual1432at20 : fitRange 14 3 2 c1432 20 10 = true := by decide +kernel
theorem actual1432at30 : fitRange 14 3 2 c1432 30 10 = true := by decide +kernel
theorem actual1432at40 : fitRange 14 3 2 c1432 40 10 = true := by decide +kernel
theorem actual1432at50 : fitRange 14 3 2 c1432 50 10 = true := by decide +kernel
theorem actual1432at60 : fitRange 14 3 2 c1432 60 10 = true := by decide +kernel
theorem actual1432at70 : fitRange 14 3 2 c1432 70 10 = true := by decide +kernel
theorem actual1432at80 : fitRange 14 3 2 c1432 80 10 = true := by decide +kernel
theorem actual1432at90 : fitRange 14 3 2 c1432 90 10 = true := by decide +kernel
theorem actual1432at100 : fitRange 14 3 2 c1432 100 10 = true := by decide +kernel
theorem actual1432at110 : fitRange 14 3 2 c1432 110 10 = true := by decide +kernel
theorem actual1432at120 : fitRange 14 3 2 c1432 120 10 = true := by decide +kernel
theorem actual1432at130 : fitRange 14 3 2 c1432 130 10 = true := by decide +kernel
theorem actual1432at140 : fitRange 14 3 2 c1432 140 10 = true := by decide +kernel
theorem actual1432at150 : fitRange 14 3 2 c1432 150 10 = true := by decide +kernel
theorem actual1432at160 : fitRange 14 3 2 c1432 160 10 = true := by decide +kernel
theorem actual1432at170 : fitRange 14 3 2 c1432 170 10 = true := by decide +kernel
theorem actual1432at180 : fitRange 14 3 2 c1432 180 10 = true := by decide +kernel
theorem actual1432at190 : fitRange 14 3 2 c1432 190 10 = true := by decide +kernel
theorem actual1432at200 : fitRange 14 3 2 c1432 200 10 = true := by decide +kernel
theorem actual1432at210 : fitRange 14 3 2 c1432 210 10 = true := by decide +kernel
theorem actual1432at220 : fitRange 14 3 2 c1432 220 10 = true := by decide +kernel
theorem actual1432at230 : fitRange 14 3 2 c1432 230 10 = true := by decide +kernel
theorem actual1432at240 : fitRange 14 3 2 c1432 240 10 = true := by decide +kernel
theorem actual1432at250 : fitRange 14 3 2 c1432 250 10 = true := by decide +kernel
theorem actual1432at260 : fitRange 14 3 2 c1432 260 10 = true := by decide +kernel
theorem actual1432at270 : fitRange 14 3 2 c1432 270 10 = true := by decide +kernel
theorem actual1432at280 : fitRange 14 3 2 c1432 280 10 = true := by decide +kernel
theorem actual1432at290 : fitRange 14 3 2 c1432 290 10 = true := by decide +kernel
theorem actual1432at300 : fitRange 14 3 2 c1432 300 10 = true := by decide +kernel
theorem actual1432at310 : fitRange 14 3 2 c1432 310 10 = true := by decide +kernel
theorem actual1432at320 : fitRange 14 3 2 c1432 320 10 = true := by decide +kernel
theorem actual1432at330 : fitRange 14 3 2 c1432 330 2 = true := by decide +kernel

theorem fitted1432 : Fitted 14 3 2 c1432 := by
  have h : central 14 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1432at0 actual1432at10) (fit_append (x:=10) (y:=10) actual1432at20 actual1432at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1432at40 actual1432at50) (fit_append (x:=10) (y:=10) actual1432at60 actual1432at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1432at80 actual1432at90) (fit_append (x:=10) (y:=10) actual1432at100 actual1432at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1432at120 actual1432at130) (fit_append (x:=10) (y:=20) actual1432at140 (fit_append (x:=10) (y:=10) actual1432at150 actual1432at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1432at170 actual1432at180) (fit_append (x:=10) (y:=10) actual1432at190 actual1432at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1432at210 actual1432at220) (fit_append (x:=10) (y:=10) actual1432at230 actual1432at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1432at250 actual1432at260) (fit_append (x:=10) (y:=10) actual1432at270 actual1432at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1432at290 actual1432at300) (fit_append (x:=10) (y:=12) actual1432at310 (fit_append (x:=10) (y:=2) actual1432at320 actual1432at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1432
