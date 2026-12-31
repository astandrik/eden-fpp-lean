import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1430

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1430at0 : fitRange 14 3 0 c1430 0 10 = true := by decide +kernel
theorem actual1430at10 : fitRange 14 3 0 c1430 10 10 = true := by decide +kernel
theorem actual1430at20 : fitRange 14 3 0 c1430 20 10 = true := by decide +kernel
theorem actual1430at30 : fitRange 14 3 0 c1430 30 10 = true := by decide +kernel
theorem actual1430at40 : fitRange 14 3 0 c1430 40 10 = true := by decide +kernel
theorem actual1430at50 : fitRange 14 3 0 c1430 50 10 = true := by decide +kernel
theorem actual1430at60 : fitRange 14 3 0 c1430 60 10 = true := by decide +kernel
theorem actual1430at70 : fitRange 14 3 0 c1430 70 10 = true := by decide +kernel
theorem actual1430at80 : fitRange 14 3 0 c1430 80 10 = true := by decide +kernel
theorem actual1430at90 : fitRange 14 3 0 c1430 90 10 = true := by decide +kernel
theorem actual1430at100 : fitRange 14 3 0 c1430 100 10 = true := by decide +kernel
theorem actual1430at110 : fitRange 14 3 0 c1430 110 10 = true := by decide +kernel
theorem actual1430at120 : fitRange 14 3 0 c1430 120 10 = true := by decide +kernel
theorem actual1430at130 : fitRange 14 3 0 c1430 130 10 = true := by decide +kernel
theorem actual1430at140 : fitRange 14 3 0 c1430 140 10 = true := by decide +kernel
theorem actual1430at150 : fitRange 14 3 0 c1430 150 10 = true := by decide +kernel
theorem actual1430at160 : fitRange 14 3 0 c1430 160 10 = true := by decide +kernel
theorem actual1430at170 : fitRange 14 3 0 c1430 170 10 = true := by decide +kernel
theorem actual1430at180 : fitRange 14 3 0 c1430 180 10 = true := by decide +kernel
theorem actual1430at190 : fitRange 14 3 0 c1430 190 10 = true := by decide +kernel
theorem actual1430at200 : fitRange 14 3 0 c1430 200 10 = true := by decide +kernel
theorem actual1430at210 : fitRange 14 3 0 c1430 210 10 = true := by decide +kernel
theorem actual1430at220 : fitRange 14 3 0 c1430 220 10 = true := by decide +kernel
theorem actual1430at230 : fitRange 14 3 0 c1430 230 10 = true := by decide +kernel
theorem actual1430at240 : fitRange 14 3 0 c1430 240 10 = true := by decide +kernel
theorem actual1430at250 : fitRange 14 3 0 c1430 250 10 = true := by decide +kernel
theorem actual1430at260 : fitRange 14 3 0 c1430 260 10 = true := by decide +kernel
theorem actual1430at270 : fitRange 14 3 0 c1430 270 10 = true := by decide +kernel
theorem actual1430at280 : fitRange 14 3 0 c1430 280 10 = true := by decide +kernel
theorem actual1430at290 : fitRange 14 3 0 c1430 290 10 = true := by decide +kernel
theorem actual1430at300 : fitRange 14 3 0 c1430 300 10 = true := by decide +kernel
theorem actual1430at310 : fitRange 14 3 0 c1430 310 10 = true := by decide +kernel
theorem actual1430at320 : fitRange 14 3 0 c1430 320 10 = true := by decide +kernel
theorem actual1430at330 : fitRange 14 3 0 c1430 330 2 = true := by decide +kernel

theorem fitted1430 : Fitted 14 3 0 c1430 := by
  have h : central 14 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1430at0 actual1430at10) (fit_append (x:=10) (y:=10) actual1430at20 actual1430at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1430at40 actual1430at50) (fit_append (x:=10) (y:=10) actual1430at60 actual1430at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1430at80 actual1430at90) (fit_append (x:=10) (y:=10) actual1430at100 actual1430at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1430at120 actual1430at130) (fit_append (x:=10) (y:=20) actual1430at140 (fit_append (x:=10) (y:=10) actual1430at150 actual1430at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1430at170 actual1430at180) (fit_append (x:=10) (y:=10) actual1430at190 actual1430at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1430at210 actual1430at220) (fit_append (x:=10) (y:=10) actual1430at230 actual1430at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1430at250 actual1430at260) (fit_append (x:=10) (y:=10) actual1430at270 actual1430at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1430at290 actual1430at300) (fit_append (x:=10) (y:=12) actual1430at310 (fit_append (x:=10) (y:=2) actual1430at320 actual1430at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1430
