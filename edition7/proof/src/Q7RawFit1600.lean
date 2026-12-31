import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1600

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1600at0 : fitRange 16 0 0 c1600 0 10 = true := by decide +kernel
theorem actual1600at10 : fitRange 16 0 0 c1600 10 10 = true := by decide +kernel
theorem actual1600at20 : fitRange 16 0 0 c1600 20 10 = true := by decide +kernel
theorem actual1600at30 : fitRange 16 0 0 c1600 30 10 = true := by decide +kernel
theorem actual1600at40 : fitRange 16 0 0 c1600 40 10 = true := by decide +kernel
theorem actual1600at50 : fitRange 16 0 0 c1600 50 10 = true := by decide +kernel
theorem actual1600at60 : fitRange 16 0 0 c1600 60 10 = true := by decide +kernel
theorem actual1600at70 : fitRange 16 0 0 c1600 70 10 = true := by decide +kernel
theorem actual1600at80 : fitRange 16 0 0 c1600 80 10 = true := by decide +kernel
theorem actual1600at90 : fitRange 16 0 0 c1600 90 10 = true := by decide +kernel
theorem actual1600at100 : fitRange 16 0 0 c1600 100 10 = true := by decide +kernel
theorem actual1600at110 : fitRange 16 0 0 c1600 110 10 = true := by decide +kernel
theorem actual1600at120 : fitRange 16 0 0 c1600 120 10 = true := by decide +kernel
theorem actual1600at130 : fitRange 16 0 0 c1600 130 10 = true := by decide +kernel
theorem actual1600at140 : fitRange 16 0 0 c1600 140 10 = true := by decide +kernel
theorem actual1600at150 : fitRange 16 0 0 c1600 150 10 = true := by decide +kernel
theorem actual1600at160 : fitRange 16 0 0 c1600 160 10 = true := by decide +kernel
theorem actual1600at170 : fitRange 16 0 0 c1600 170 10 = true := by decide +kernel
theorem actual1600at180 : fitRange 16 0 0 c1600 180 10 = true := by decide +kernel
theorem actual1600at190 : fitRange 16 0 0 c1600 190 10 = true := by decide +kernel
theorem actual1600at200 : fitRange 16 0 0 c1600 200 10 = true := by decide +kernel
theorem actual1600at210 : fitRange 16 0 0 c1600 210 10 = true := by decide +kernel
theorem actual1600at220 : fitRange 16 0 0 c1600 220 10 = true := by decide +kernel
theorem actual1600at230 : fitRange 16 0 0 c1600 230 10 = true := by decide +kernel
theorem actual1600at240 : fitRange 16 0 0 c1600 240 10 = true := by decide +kernel
theorem actual1600at250 : fitRange 16 0 0 c1600 250 10 = true := by decide +kernel
theorem actual1600at260 : fitRange 16 0 0 c1600 260 10 = true := by decide +kernel
theorem actual1600at270 : fitRange 16 0 0 c1600 270 10 = true := by decide +kernel
theorem actual1600at280 : fitRange 16 0 0 c1600 280 10 = true := by decide +kernel
theorem actual1600at290 : fitRange 16 0 0 c1600 290 10 = true := by decide +kernel
theorem actual1600at300 : fitRange 16 0 0 c1600 300 10 = true := by decide +kernel
theorem actual1600at310 : fitRange 16 0 0 c1600 310 10 = true := by decide +kernel
theorem actual1600at320 : fitRange 16 0 0 c1600 320 10 = true := by decide +kernel
theorem actual1600at330 : fitRange 16 0 0 c1600 330 10 = true := by decide +kernel

theorem fitted1600 : Fitted 16 0 0 c1600 := by
  have h : central 16 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=170) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1600at0 actual1600at10) (fit_append (x:=10) (y:=10) actual1600at20 actual1600at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1600at40 actual1600at50) (fit_append (x:=10) (y:=10) actual1600at60 actual1600at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1600at80 actual1600at90) (fit_append (x:=10) (y:=10) actual1600at100 actual1600at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1600at120 actual1600at130) (fit_append (x:=10) (y:=20) actual1600at140 (fit_append (x:=10) (y:=10) actual1600at150 actual1600at160))))) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1600at170 actual1600at180) (fit_append (x:=10) (y:=10) actual1600at190 actual1600at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1600at210 actual1600at220) (fit_append (x:=10) (y:=10) actual1600at230 actual1600at240))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1600at250 actual1600at260) (fit_append (x:=10) (y:=10) actual1600at270 actual1600at280)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1600at290 actual1600at300) (fit_append (x:=10) (y:=20) actual1600at310 (fit_append (x:=10) (y:=10) actual1600at320 actual1600at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1600
