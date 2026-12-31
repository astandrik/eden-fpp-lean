import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1411

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1411at0 : fitRange 14 1 1 c1411 0 10 = true := by decide +kernel
theorem actual1411at10 : fitRange 14 1 1 c1411 10 10 = true := by decide +kernel
theorem actual1411at20 : fitRange 14 1 1 c1411 20 10 = true := by decide +kernel
theorem actual1411at30 : fitRange 14 1 1 c1411 30 10 = true := by decide +kernel
theorem actual1411at40 : fitRange 14 1 1 c1411 40 10 = true := by decide +kernel
theorem actual1411at50 : fitRange 14 1 1 c1411 50 10 = true := by decide +kernel
theorem actual1411at60 : fitRange 14 1 1 c1411 60 10 = true := by decide +kernel
theorem actual1411at70 : fitRange 14 1 1 c1411 70 10 = true := by decide +kernel
theorem actual1411at80 : fitRange 14 1 1 c1411 80 10 = true := by decide +kernel
theorem actual1411at90 : fitRange 14 1 1 c1411 90 10 = true := by decide +kernel
theorem actual1411at100 : fitRange 14 1 1 c1411 100 10 = true := by decide +kernel
theorem actual1411at110 : fitRange 14 1 1 c1411 110 10 = true := by decide +kernel
theorem actual1411at120 : fitRange 14 1 1 c1411 120 10 = true := by decide +kernel
theorem actual1411at130 : fitRange 14 1 1 c1411 130 10 = true := by decide +kernel
theorem actual1411at140 : fitRange 14 1 1 c1411 140 10 = true := by decide +kernel
theorem actual1411at150 : fitRange 14 1 1 c1411 150 10 = true := by decide +kernel
theorem actual1411at160 : fitRange 14 1 1 c1411 160 10 = true := by decide +kernel
theorem actual1411at170 : fitRange 14 1 1 c1411 170 10 = true := by decide +kernel
theorem actual1411at180 : fitRange 14 1 1 c1411 180 10 = true := by decide +kernel
theorem actual1411at190 : fitRange 14 1 1 c1411 190 10 = true := by decide +kernel
theorem actual1411at200 : fitRange 14 1 1 c1411 200 10 = true := by decide +kernel
theorem actual1411at210 : fitRange 14 1 1 c1411 210 10 = true := by decide +kernel
theorem actual1411at220 : fitRange 14 1 1 c1411 220 10 = true := by decide +kernel
theorem actual1411at230 : fitRange 14 1 1 c1411 230 10 = true := by decide +kernel
theorem actual1411at240 : fitRange 14 1 1 c1411 240 10 = true := by decide +kernel
theorem actual1411at250 : fitRange 14 1 1 c1411 250 10 = true := by decide +kernel
theorem actual1411at260 : fitRange 14 1 1 c1411 260 10 = true := by decide +kernel
theorem actual1411at270 : fitRange 14 1 1 c1411 270 10 = true := by decide +kernel
theorem actual1411at280 : fitRange 14 1 1 c1411 280 10 = true := by decide +kernel
theorem actual1411at290 : fitRange 14 1 1 c1411 290 10 = true := by decide +kernel
theorem actual1411at300 : fitRange 14 1 1 c1411 300 10 = true := by decide +kernel
theorem actual1411at310 : fitRange 14 1 1 c1411 310 10 = true := by decide +kernel
theorem actual1411at320 : fitRange 14 1 1 c1411 320 10 = true := by decide +kernel
theorem actual1411at330 : fitRange 14 1 1 c1411 330 2 = true := by decide +kernel

theorem fitted1411 : Fitted 14 1 1 c1411 := by
  have h : central 14 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1411at0 actual1411at10) (fit_append (x:=10) (y:=10) actual1411at20 actual1411at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1411at40 actual1411at50) (fit_append (x:=10) (y:=10) actual1411at60 actual1411at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1411at80 actual1411at90) (fit_append (x:=10) (y:=10) actual1411at100 actual1411at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1411at120 actual1411at130) (fit_append (x:=10) (y:=20) actual1411at140 (fit_append (x:=10) (y:=10) actual1411at150 actual1411at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1411at170 actual1411at180) (fit_append (x:=10) (y:=10) actual1411at190 actual1411at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1411at210 actual1411at220) (fit_append (x:=10) (y:=10) actual1411at230 actual1411at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1411at250 actual1411at260) (fit_append (x:=10) (y:=10) actual1411at270 actual1411at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1411at290 actual1411at300) (fit_append (x:=10) (y:=12) actual1411at310 (fit_append (x:=10) (y:=2) actual1411at320 actual1411at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1411
