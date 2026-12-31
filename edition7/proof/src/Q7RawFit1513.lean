import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1513

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1513at0 : fitRange 15 1 3 c1513 0 10 = true := by decide +kernel
theorem actual1513at10 : fitRange 15 1 3 c1513 10 10 = true := by decide +kernel
theorem actual1513at20 : fitRange 15 1 3 c1513 20 10 = true := by decide +kernel
theorem actual1513at30 : fitRange 15 1 3 c1513 30 10 = true := by decide +kernel
theorem actual1513at40 : fitRange 15 1 3 c1513 40 10 = true := by decide +kernel
theorem actual1513at50 : fitRange 15 1 3 c1513 50 10 = true := by decide +kernel
theorem actual1513at60 : fitRange 15 1 3 c1513 60 10 = true := by decide +kernel
theorem actual1513at70 : fitRange 15 1 3 c1513 70 10 = true := by decide +kernel
theorem actual1513at80 : fitRange 15 1 3 c1513 80 10 = true := by decide +kernel
theorem actual1513at90 : fitRange 15 1 3 c1513 90 10 = true := by decide +kernel
theorem actual1513at100 : fitRange 15 1 3 c1513 100 10 = true := by decide +kernel
theorem actual1513at110 : fitRange 15 1 3 c1513 110 10 = true := by decide +kernel
theorem actual1513at120 : fitRange 15 1 3 c1513 120 10 = true := by decide +kernel
theorem actual1513at130 : fitRange 15 1 3 c1513 130 10 = true := by decide +kernel
theorem actual1513at140 : fitRange 15 1 3 c1513 140 10 = true := by decide +kernel
theorem actual1513at150 : fitRange 15 1 3 c1513 150 10 = true := by decide +kernel
theorem actual1513at160 : fitRange 15 1 3 c1513 160 10 = true := by decide +kernel
theorem actual1513at170 : fitRange 15 1 3 c1513 170 10 = true := by decide +kernel
theorem actual1513at180 : fitRange 15 1 3 c1513 180 10 = true := by decide +kernel
theorem actual1513at190 : fitRange 15 1 3 c1513 190 10 = true := by decide +kernel
theorem actual1513at200 : fitRange 15 1 3 c1513 200 10 = true := by decide +kernel
theorem actual1513at210 : fitRange 15 1 3 c1513 210 10 = true := by decide +kernel
theorem actual1513at220 : fitRange 15 1 3 c1513 220 10 = true := by decide +kernel
theorem actual1513at230 : fitRange 15 1 3 c1513 230 10 = true := by decide +kernel
theorem actual1513at240 : fitRange 15 1 3 c1513 240 10 = true := by decide +kernel
theorem actual1513at250 : fitRange 15 1 3 c1513 250 10 = true := by decide +kernel
theorem actual1513at260 : fitRange 15 1 3 c1513 260 10 = true := by decide +kernel
theorem actual1513at270 : fitRange 15 1 3 c1513 270 10 = true := by decide +kernel
theorem actual1513at280 : fitRange 15 1 3 c1513 280 10 = true := by decide +kernel
theorem actual1513at290 : fitRange 15 1 3 c1513 290 10 = true := by decide +kernel
theorem actual1513at300 : fitRange 15 1 3 c1513 300 10 = true := by decide +kernel
theorem actual1513at310 : fitRange 15 1 3 c1513 310 10 = true := by decide +kernel
theorem actual1513at320 : fitRange 15 1 3 c1513 320 10 = true := by decide +kernel
theorem actual1513at330 : fitRange 15 1 3 c1513 330 6 = true := by decide +kernel

theorem fitted1513 : Fitted 15 1 3 c1513 := by
  have h : central 15 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1513at0 actual1513at10) (fit_append (x:=10) (y:=10) actual1513at20 actual1513at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1513at40 actual1513at50) (fit_append (x:=10) (y:=10) actual1513at60 actual1513at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1513at80 actual1513at90) (fit_append (x:=10) (y:=10) actual1513at100 actual1513at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1513at120 actual1513at130) (fit_append (x:=10) (y:=20) actual1513at140 (fit_append (x:=10) (y:=10) actual1513at150 actual1513at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1513at170 actual1513at180) (fit_append (x:=10) (y:=10) actual1513at190 actual1513at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1513at210 actual1513at220) (fit_append (x:=10) (y:=10) actual1513at230 actual1513at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1513at250 actual1513at260) (fit_append (x:=10) (y:=10) actual1513at270 actual1513at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1513at290 actual1513at300) (fit_append (x:=10) (y:=16) actual1513at310 (fit_append (x:=10) (y:=6) actual1513at320 actual1513at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1513
