import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1410

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1410at0 : fitRange 14 1 0 c1410 0 10 = true := by decide +kernel
theorem actual1410at10 : fitRange 14 1 0 c1410 10 10 = true := by decide +kernel
theorem actual1410at20 : fitRange 14 1 0 c1410 20 10 = true := by decide +kernel
theorem actual1410at30 : fitRange 14 1 0 c1410 30 10 = true := by decide +kernel
theorem actual1410at40 : fitRange 14 1 0 c1410 40 10 = true := by decide +kernel
theorem actual1410at50 : fitRange 14 1 0 c1410 50 10 = true := by decide +kernel
theorem actual1410at60 : fitRange 14 1 0 c1410 60 10 = true := by decide +kernel
theorem actual1410at70 : fitRange 14 1 0 c1410 70 10 = true := by decide +kernel
theorem actual1410at80 : fitRange 14 1 0 c1410 80 10 = true := by decide +kernel
theorem actual1410at90 : fitRange 14 1 0 c1410 90 10 = true := by decide +kernel
theorem actual1410at100 : fitRange 14 1 0 c1410 100 10 = true := by decide +kernel
theorem actual1410at110 : fitRange 14 1 0 c1410 110 10 = true := by decide +kernel
theorem actual1410at120 : fitRange 14 1 0 c1410 120 10 = true := by decide +kernel
theorem actual1410at130 : fitRange 14 1 0 c1410 130 10 = true := by decide +kernel
theorem actual1410at140 : fitRange 14 1 0 c1410 140 10 = true := by decide +kernel
theorem actual1410at150 : fitRange 14 1 0 c1410 150 10 = true := by decide +kernel
theorem actual1410at160 : fitRange 14 1 0 c1410 160 10 = true := by decide +kernel
theorem actual1410at170 : fitRange 14 1 0 c1410 170 10 = true := by decide +kernel
theorem actual1410at180 : fitRange 14 1 0 c1410 180 10 = true := by decide +kernel
theorem actual1410at190 : fitRange 14 1 0 c1410 190 10 = true := by decide +kernel
theorem actual1410at200 : fitRange 14 1 0 c1410 200 10 = true := by decide +kernel
theorem actual1410at210 : fitRange 14 1 0 c1410 210 10 = true := by decide +kernel
theorem actual1410at220 : fitRange 14 1 0 c1410 220 10 = true := by decide +kernel
theorem actual1410at230 : fitRange 14 1 0 c1410 230 10 = true := by decide +kernel
theorem actual1410at240 : fitRange 14 1 0 c1410 240 10 = true := by decide +kernel
theorem actual1410at250 : fitRange 14 1 0 c1410 250 10 = true := by decide +kernel
theorem actual1410at260 : fitRange 14 1 0 c1410 260 10 = true := by decide +kernel
theorem actual1410at270 : fitRange 14 1 0 c1410 270 10 = true := by decide +kernel
theorem actual1410at280 : fitRange 14 1 0 c1410 280 10 = true := by decide +kernel
theorem actual1410at290 : fitRange 14 1 0 c1410 290 10 = true := by decide +kernel
theorem actual1410at300 : fitRange 14 1 0 c1410 300 10 = true := by decide +kernel
theorem actual1410at310 : fitRange 14 1 0 c1410 310 10 = true := by decide +kernel
theorem actual1410at320 : fitRange 14 1 0 c1410 320 10 = true := by decide +kernel
theorem actual1410at330 : fitRange 14 1 0 c1410 330 2 = true := by decide +kernel

theorem fitted1410 : Fitted 14 1 0 c1410 := by
  have h : central 14 1 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1410at0 actual1410at10) (fit_append (x:=10) (y:=10) actual1410at20 actual1410at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1410at40 actual1410at50) (fit_append (x:=10) (y:=10) actual1410at60 actual1410at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1410at80 actual1410at90) (fit_append (x:=10) (y:=10) actual1410at100 actual1410at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1410at120 actual1410at130) (fit_append (x:=10) (y:=20) actual1410at140 (fit_append (x:=10) (y:=10) actual1410at150 actual1410at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1410at170 actual1410at180) (fit_append (x:=10) (y:=10) actual1410at190 actual1410at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1410at210 actual1410at220) (fit_append (x:=10) (y:=10) actual1410at230 actual1410at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1410at250 actual1410at260) (fit_append (x:=10) (y:=10) actual1410at270 actual1410at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1410at290 actual1410at300) (fit_append (x:=10) (y:=12) actual1410at310 (fit_append (x:=10) (y:=2) actual1410at320 actual1410at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1410
