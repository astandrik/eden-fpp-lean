import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1532

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1532at0 : fitRange 15 3 2 c1532 0 10 = true := by decide +kernel
theorem actual1532at10 : fitRange 15 3 2 c1532 10 10 = true := by decide +kernel
theorem actual1532at20 : fitRange 15 3 2 c1532 20 10 = true := by decide +kernel
theorem actual1532at30 : fitRange 15 3 2 c1532 30 10 = true := by decide +kernel
theorem actual1532at40 : fitRange 15 3 2 c1532 40 10 = true := by decide +kernel
theorem actual1532at50 : fitRange 15 3 2 c1532 50 10 = true := by decide +kernel
theorem actual1532at60 : fitRange 15 3 2 c1532 60 10 = true := by decide +kernel
theorem actual1532at70 : fitRange 15 3 2 c1532 70 10 = true := by decide +kernel
theorem actual1532at80 : fitRange 15 3 2 c1532 80 10 = true := by decide +kernel
theorem actual1532at90 : fitRange 15 3 2 c1532 90 10 = true := by decide +kernel
theorem actual1532at100 : fitRange 15 3 2 c1532 100 10 = true := by decide +kernel
theorem actual1532at110 : fitRange 15 3 2 c1532 110 10 = true := by decide +kernel
theorem actual1532at120 : fitRange 15 3 2 c1532 120 10 = true := by decide +kernel
theorem actual1532at130 : fitRange 15 3 2 c1532 130 10 = true := by decide +kernel
theorem actual1532at140 : fitRange 15 3 2 c1532 140 10 = true := by decide +kernel
theorem actual1532at150 : fitRange 15 3 2 c1532 150 10 = true := by decide +kernel
theorem actual1532at160 : fitRange 15 3 2 c1532 160 10 = true := by decide +kernel
theorem actual1532at170 : fitRange 15 3 2 c1532 170 10 = true := by decide +kernel
theorem actual1532at180 : fitRange 15 3 2 c1532 180 10 = true := by decide +kernel
theorem actual1532at190 : fitRange 15 3 2 c1532 190 10 = true := by decide +kernel
theorem actual1532at200 : fitRange 15 3 2 c1532 200 10 = true := by decide +kernel
theorem actual1532at210 : fitRange 15 3 2 c1532 210 10 = true := by decide +kernel
theorem actual1532at220 : fitRange 15 3 2 c1532 220 10 = true := by decide +kernel
theorem actual1532at230 : fitRange 15 3 2 c1532 230 10 = true := by decide +kernel
theorem actual1532at240 : fitRange 15 3 2 c1532 240 10 = true := by decide +kernel
theorem actual1532at250 : fitRange 15 3 2 c1532 250 10 = true := by decide +kernel
theorem actual1532at260 : fitRange 15 3 2 c1532 260 10 = true := by decide +kernel
theorem actual1532at270 : fitRange 15 3 2 c1532 270 10 = true := by decide +kernel
theorem actual1532at280 : fitRange 15 3 2 c1532 280 10 = true := by decide +kernel
theorem actual1532at290 : fitRange 15 3 2 c1532 290 10 = true := by decide +kernel
theorem actual1532at300 : fitRange 15 3 2 c1532 300 10 = true := by decide +kernel
theorem actual1532at310 : fitRange 15 3 2 c1532 310 10 = true := by decide +kernel
theorem actual1532at320 : fitRange 15 3 2 c1532 320 10 = true := by decide +kernel
theorem actual1532at330 : fitRange 15 3 2 c1532 330 6 = true := by decide +kernel

theorem fitted1532 : Fitted 15 3 2 c1532 := by
  have h : central 15 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1532at0 actual1532at10) (fit_append (x:=10) (y:=10) actual1532at20 actual1532at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1532at40 actual1532at50) (fit_append (x:=10) (y:=10) actual1532at60 actual1532at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1532at80 actual1532at90) (fit_append (x:=10) (y:=10) actual1532at100 actual1532at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1532at120 actual1532at130) (fit_append (x:=10) (y:=20) actual1532at140 (fit_append (x:=10) (y:=10) actual1532at150 actual1532at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1532at170 actual1532at180) (fit_append (x:=10) (y:=10) actual1532at190 actual1532at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1532at210 actual1532at220) (fit_append (x:=10) (y:=10) actual1532at230 actual1532at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1532at250 actual1532at260) (fit_append (x:=10) (y:=10) actual1532at270 actual1532at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1532at290 actual1532at300) (fit_append (x:=10) (y:=16) actual1532at310 (fit_append (x:=10) (y:=6) actual1532at320 actual1532at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1532
