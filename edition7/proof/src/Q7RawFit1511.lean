import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1511

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1511at0 : fitRange 15 1 1 c1511 0 10 = true := by decide +kernel
theorem actual1511at10 : fitRange 15 1 1 c1511 10 10 = true := by decide +kernel
theorem actual1511at20 : fitRange 15 1 1 c1511 20 10 = true := by decide +kernel
theorem actual1511at30 : fitRange 15 1 1 c1511 30 10 = true := by decide +kernel
theorem actual1511at40 : fitRange 15 1 1 c1511 40 10 = true := by decide +kernel
theorem actual1511at50 : fitRange 15 1 1 c1511 50 10 = true := by decide +kernel
theorem actual1511at60 : fitRange 15 1 1 c1511 60 10 = true := by decide +kernel
theorem actual1511at70 : fitRange 15 1 1 c1511 70 10 = true := by decide +kernel
theorem actual1511at80 : fitRange 15 1 1 c1511 80 10 = true := by decide +kernel
theorem actual1511at90 : fitRange 15 1 1 c1511 90 10 = true := by decide +kernel
theorem actual1511at100 : fitRange 15 1 1 c1511 100 10 = true := by decide +kernel
theorem actual1511at110 : fitRange 15 1 1 c1511 110 10 = true := by decide +kernel
theorem actual1511at120 : fitRange 15 1 1 c1511 120 10 = true := by decide +kernel
theorem actual1511at130 : fitRange 15 1 1 c1511 130 10 = true := by decide +kernel
theorem actual1511at140 : fitRange 15 1 1 c1511 140 10 = true := by decide +kernel
theorem actual1511at150 : fitRange 15 1 1 c1511 150 10 = true := by decide +kernel
theorem actual1511at160 : fitRange 15 1 1 c1511 160 10 = true := by decide +kernel
theorem actual1511at170 : fitRange 15 1 1 c1511 170 10 = true := by decide +kernel
theorem actual1511at180 : fitRange 15 1 1 c1511 180 10 = true := by decide +kernel
theorem actual1511at190 : fitRange 15 1 1 c1511 190 10 = true := by decide +kernel
theorem actual1511at200 : fitRange 15 1 1 c1511 200 10 = true := by decide +kernel
theorem actual1511at210 : fitRange 15 1 1 c1511 210 10 = true := by decide +kernel
theorem actual1511at220 : fitRange 15 1 1 c1511 220 10 = true := by decide +kernel
theorem actual1511at230 : fitRange 15 1 1 c1511 230 10 = true := by decide +kernel
theorem actual1511at240 : fitRange 15 1 1 c1511 240 10 = true := by decide +kernel
theorem actual1511at250 : fitRange 15 1 1 c1511 250 10 = true := by decide +kernel
theorem actual1511at260 : fitRange 15 1 1 c1511 260 10 = true := by decide +kernel
theorem actual1511at270 : fitRange 15 1 1 c1511 270 10 = true := by decide +kernel
theorem actual1511at280 : fitRange 15 1 1 c1511 280 10 = true := by decide +kernel
theorem actual1511at290 : fitRange 15 1 1 c1511 290 10 = true := by decide +kernel
theorem actual1511at300 : fitRange 15 1 1 c1511 300 10 = true := by decide +kernel
theorem actual1511at310 : fitRange 15 1 1 c1511 310 10 = true := by decide +kernel
theorem actual1511at320 : fitRange 15 1 1 c1511 320 10 = true := by decide +kernel
theorem actual1511at330 : fitRange 15 1 1 c1511 330 6 = true := by decide +kernel

theorem fitted1511 : Fitted 15 1 1 c1511 := by
  have h : central 15 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1511at0 actual1511at10) (fit_append (x:=10) (y:=10) actual1511at20 actual1511at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1511at40 actual1511at50) (fit_append (x:=10) (y:=10) actual1511at60 actual1511at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1511at80 actual1511at90) (fit_append (x:=10) (y:=10) actual1511at100 actual1511at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1511at120 actual1511at130) (fit_append (x:=10) (y:=20) actual1511at140 (fit_append (x:=10) (y:=10) actual1511at150 actual1511at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1511at170 actual1511at180) (fit_append (x:=10) (y:=10) actual1511at190 actual1511at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1511at210 actual1511at220) (fit_append (x:=10) (y:=10) actual1511at230 actual1511at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1511at250 actual1511at260) (fit_append (x:=10) (y:=10) actual1511at270 actual1511at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1511at290 actual1511at300) (fit_append (x:=10) (y:=16) actual1511at310 (fit_append (x:=10) (y:=6) actual1511at320 actual1511at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1511
