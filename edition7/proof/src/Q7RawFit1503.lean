import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1503

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1503at0 : fitRange 15 0 3 c1503 0 10 = true := by decide +kernel
theorem actual1503at10 : fitRange 15 0 3 c1503 10 10 = true := by decide +kernel
theorem actual1503at20 : fitRange 15 0 3 c1503 20 10 = true := by decide +kernel
theorem actual1503at30 : fitRange 15 0 3 c1503 30 10 = true := by decide +kernel
theorem actual1503at40 : fitRange 15 0 3 c1503 40 10 = true := by decide +kernel
theorem actual1503at50 : fitRange 15 0 3 c1503 50 10 = true := by decide +kernel
theorem actual1503at60 : fitRange 15 0 3 c1503 60 10 = true := by decide +kernel
theorem actual1503at70 : fitRange 15 0 3 c1503 70 10 = true := by decide +kernel
theorem actual1503at80 : fitRange 15 0 3 c1503 80 10 = true := by decide +kernel
theorem actual1503at90 : fitRange 15 0 3 c1503 90 10 = true := by decide +kernel
theorem actual1503at100 : fitRange 15 0 3 c1503 100 10 = true := by decide +kernel
theorem actual1503at110 : fitRange 15 0 3 c1503 110 10 = true := by decide +kernel
theorem actual1503at120 : fitRange 15 0 3 c1503 120 10 = true := by decide +kernel
theorem actual1503at130 : fitRange 15 0 3 c1503 130 10 = true := by decide +kernel
theorem actual1503at140 : fitRange 15 0 3 c1503 140 10 = true := by decide +kernel
theorem actual1503at150 : fitRange 15 0 3 c1503 150 10 = true := by decide +kernel
theorem actual1503at160 : fitRange 15 0 3 c1503 160 10 = true := by decide +kernel
theorem actual1503at170 : fitRange 15 0 3 c1503 170 10 = true := by decide +kernel
theorem actual1503at180 : fitRange 15 0 3 c1503 180 10 = true := by decide +kernel
theorem actual1503at190 : fitRange 15 0 3 c1503 190 10 = true := by decide +kernel
theorem actual1503at200 : fitRange 15 0 3 c1503 200 10 = true := by decide +kernel
theorem actual1503at210 : fitRange 15 0 3 c1503 210 10 = true := by decide +kernel
theorem actual1503at220 : fitRange 15 0 3 c1503 220 10 = true := by decide +kernel
theorem actual1503at230 : fitRange 15 0 3 c1503 230 10 = true := by decide +kernel
theorem actual1503at240 : fitRange 15 0 3 c1503 240 10 = true := by decide +kernel
theorem actual1503at250 : fitRange 15 0 3 c1503 250 10 = true := by decide +kernel
theorem actual1503at260 : fitRange 15 0 3 c1503 260 10 = true := by decide +kernel
theorem actual1503at270 : fitRange 15 0 3 c1503 270 10 = true := by decide +kernel
theorem actual1503at280 : fitRange 15 0 3 c1503 280 10 = true := by decide +kernel
theorem actual1503at290 : fitRange 15 0 3 c1503 290 10 = true := by decide +kernel
theorem actual1503at300 : fitRange 15 0 3 c1503 300 10 = true := by decide +kernel
theorem actual1503at310 : fitRange 15 0 3 c1503 310 10 = true := by decide +kernel
theorem actual1503at320 : fitRange 15 0 3 c1503 320 10 = true := by decide +kernel
theorem actual1503at330 : fitRange 15 0 3 c1503 330 6 = true := by decide +kernel

theorem fitted1503 : Fitted 15 0 3 c1503 := by
  have h : central 15 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1503at0 actual1503at10) (fit_append (x:=10) (y:=10) actual1503at20 actual1503at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1503at40 actual1503at50) (fit_append (x:=10) (y:=10) actual1503at60 actual1503at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1503at80 actual1503at90) (fit_append (x:=10) (y:=10) actual1503at100 actual1503at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1503at120 actual1503at130) (fit_append (x:=10) (y:=20) actual1503at140 (fit_append (x:=10) (y:=10) actual1503at150 actual1503at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1503at170 actual1503at180) (fit_append (x:=10) (y:=10) actual1503at190 actual1503at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1503at210 actual1503at220) (fit_append (x:=10) (y:=10) actual1503at230 actual1503at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1503at250 actual1503at260) (fit_append (x:=10) (y:=10) actual1503at270 actual1503at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1503at290 actual1503at300) (fit_append (x:=10) (y:=16) actual1503at310 (fit_append (x:=10) (y:=6) actual1503at320 actual1503at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1503
