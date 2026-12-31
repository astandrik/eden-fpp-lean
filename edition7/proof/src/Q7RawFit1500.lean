import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1500

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1500at0 : fitRange 15 0 0 c1500 0 10 = true := by decide +kernel
theorem actual1500at10 : fitRange 15 0 0 c1500 10 10 = true := by decide +kernel
theorem actual1500at20 : fitRange 15 0 0 c1500 20 10 = true := by decide +kernel
theorem actual1500at30 : fitRange 15 0 0 c1500 30 10 = true := by decide +kernel
theorem actual1500at40 : fitRange 15 0 0 c1500 40 10 = true := by decide +kernel
theorem actual1500at50 : fitRange 15 0 0 c1500 50 10 = true := by decide +kernel
theorem actual1500at60 : fitRange 15 0 0 c1500 60 10 = true := by decide +kernel
theorem actual1500at70 : fitRange 15 0 0 c1500 70 10 = true := by decide +kernel
theorem actual1500at80 : fitRange 15 0 0 c1500 80 10 = true := by decide +kernel
theorem actual1500at90 : fitRange 15 0 0 c1500 90 10 = true := by decide +kernel
theorem actual1500at100 : fitRange 15 0 0 c1500 100 10 = true := by decide +kernel
theorem actual1500at110 : fitRange 15 0 0 c1500 110 10 = true := by decide +kernel
theorem actual1500at120 : fitRange 15 0 0 c1500 120 10 = true := by decide +kernel
theorem actual1500at130 : fitRange 15 0 0 c1500 130 10 = true := by decide +kernel
theorem actual1500at140 : fitRange 15 0 0 c1500 140 10 = true := by decide +kernel
theorem actual1500at150 : fitRange 15 0 0 c1500 150 10 = true := by decide +kernel
theorem actual1500at160 : fitRange 15 0 0 c1500 160 10 = true := by decide +kernel
theorem actual1500at170 : fitRange 15 0 0 c1500 170 10 = true := by decide +kernel
theorem actual1500at180 : fitRange 15 0 0 c1500 180 10 = true := by decide +kernel
theorem actual1500at190 : fitRange 15 0 0 c1500 190 10 = true := by decide +kernel
theorem actual1500at200 : fitRange 15 0 0 c1500 200 10 = true := by decide +kernel
theorem actual1500at210 : fitRange 15 0 0 c1500 210 10 = true := by decide +kernel
theorem actual1500at220 : fitRange 15 0 0 c1500 220 10 = true := by decide +kernel
theorem actual1500at230 : fitRange 15 0 0 c1500 230 10 = true := by decide +kernel
theorem actual1500at240 : fitRange 15 0 0 c1500 240 10 = true := by decide +kernel
theorem actual1500at250 : fitRange 15 0 0 c1500 250 10 = true := by decide +kernel
theorem actual1500at260 : fitRange 15 0 0 c1500 260 10 = true := by decide +kernel
theorem actual1500at270 : fitRange 15 0 0 c1500 270 10 = true := by decide +kernel
theorem actual1500at280 : fitRange 15 0 0 c1500 280 10 = true := by decide +kernel
theorem actual1500at290 : fitRange 15 0 0 c1500 290 10 = true := by decide +kernel
theorem actual1500at300 : fitRange 15 0 0 c1500 300 10 = true := by decide +kernel
theorem actual1500at310 : fitRange 15 0 0 c1500 310 10 = true := by decide +kernel
theorem actual1500at320 : fitRange 15 0 0 c1500 320 10 = true := by decide +kernel
theorem actual1500at330 : fitRange 15 0 0 c1500 330 6 = true := by decide +kernel

theorem fitted1500 : Fitted 15 0 0 c1500 := by
  have h : central 15 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1500at0 actual1500at10) (fit_append (x:=10) (y:=10) actual1500at20 actual1500at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1500at40 actual1500at50) (fit_append (x:=10) (y:=10) actual1500at60 actual1500at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1500at80 actual1500at90) (fit_append (x:=10) (y:=10) actual1500at100 actual1500at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1500at120 actual1500at130) (fit_append (x:=10) (y:=20) actual1500at140 (fit_append (x:=10) (y:=10) actual1500at150 actual1500at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1500at170 actual1500at180) (fit_append (x:=10) (y:=10) actual1500at190 actual1500at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1500at210 actual1500at220) (fit_append (x:=10) (y:=10) actual1500at230 actual1500at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1500at250 actual1500at260) (fit_append (x:=10) (y:=10) actual1500at270 actual1500at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1500at290 actual1500at300) (fit_append (x:=10) (y:=16) actual1500at310 (fit_append (x:=10) (y:=6) actual1500at320 actual1500at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1500
