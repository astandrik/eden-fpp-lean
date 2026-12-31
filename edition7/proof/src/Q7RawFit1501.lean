import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1501

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1501at0 : fitRange 15 0 1 c1501 0 10 = true := by decide +kernel
theorem actual1501at10 : fitRange 15 0 1 c1501 10 10 = true := by decide +kernel
theorem actual1501at20 : fitRange 15 0 1 c1501 20 10 = true := by decide +kernel
theorem actual1501at30 : fitRange 15 0 1 c1501 30 10 = true := by decide +kernel
theorem actual1501at40 : fitRange 15 0 1 c1501 40 10 = true := by decide +kernel
theorem actual1501at50 : fitRange 15 0 1 c1501 50 10 = true := by decide +kernel
theorem actual1501at60 : fitRange 15 0 1 c1501 60 10 = true := by decide +kernel
theorem actual1501at70 : fitRange 15 0 1 c1501 70 10 = true := by decide +kernel
theorem actual1501at80 : fitRange 15 0 1 c1501 80 10 = true := by decide +kernel
theorem actual1501at90 : fitRange 15 0 1 c1501 90 10 = true := by decide +kernel
theorem actual1501at100 : fitRange 15 0 1 c1501 100 10 = true := by decide +kernel
theorem actual1501at110 : fitRange 15 0 1 c1501 110 10 = true := by decide +kernel
theorem actual1501at120 : fitRange 15 0 1 c1501 120 10 = true := by decide +kernel
theorem actual1501at130 : fitRange 15 0 1 c1501 130 10 = true := by decide +kernel
theorem actual1501at140 : fitRange 15 0 1 c1501 140 10 = true := by decide +kernel
theorem actual1501at150 : fitRange 15 0 1 c1501 150 10 = true := by decide +kernel
theorem actual1501at160 : fitRange 15 0 1 c1501 160 10 = true := by decide +kernel
theorem actual1501at170 : fitRange 15 0 1 c1501 170 10 = true := by decide +kernel
theorem actual1501at180 : fitRange 15 0 1 c1501 180 10 = true := by decide +kernel
theorem actual1501at190 : fitRange 15 0 1 c1501 190 10 = true := by decide +kernel
theorem actual1501at200 : fitRange 15 0 1 c1501 200 10 = true := by decide +kernel
theorem actual1501at210 : fitRange 15 0 1 c1501 210 10 = true := by decide +kernel
theorem actual1501at220 : fitRange 15 0 1 c1501 220 10 = true := by decide +kernel
theorem actual1501at230 : fitRange 15 0 1 c1501 230 10 = true := by decide +kernel
theorem actual1501at240 : fitRange 15 0 1 c1501 240 10 = true := by decide +kernel
theorem actual1501at250 : fitRange 15 0 1 c1501 250 10 = true := by decide +kernel
theorem actual1501at260 : fitRange 15 0 1 c1501 260 10 = true := by decide +kernel
theorem actual1501at270 : fitRange 15 0 1 c1501 270 10 = true := by decide +kernel
theorem actual1501at280 : fitRange 15 0 1 c1501 280 10 = true := by decide +kernel
theorem actual1501at290 : fitRange 15 0 1 c1501 290 10 = true := by decide +kernel
theorem actual1501at300 : fitRange 15 0 1 c1501 300 10 = true := by decide +kernel
theorem actual1501at310 : fitRange 15 0 1 c1501 310 10 = true := by decide +kernel
theorem actual1501at320 : fitRange 15 0 1 c1501 320 10 = true := by decide +kernel
theorem actual1501at330 : fitRange 15 0 1 c1501 330 6 = true := by decide +kernel

theorem fitted1501 : Fitted 15 0 1 c1501 := by
  have h : central 15 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1501at0 actual1501at10) (fit_append (x:=10) (y:=10) actual1501at20 actual1501at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1501at40 actual1501at50) (fit_append (x:=10) (y:=10) actual1501at60 actual1501at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1501at80 actual1501at90) (fit_append (x:=10) (y:=10) actual1501at100 actual1501at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1501at120 actual1501at130) (fit_append (x:=10) (y:=20) actual1501at140 (fit_append (x:=10) (y:=10) actual1501at150 actual1501at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1501at170 actual1501at180) (fit_append (x:=10) (y:=10) actual1501at190 actual1501at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1501at210 actual1501at220) (fit_append (x:=10) (y:=10) actual1501at230 actual1501at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1501at250 actual1501at260) (fit_append (x:=10) (y:=10) actual1501at270 actual1501at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1501at290 actual1501at300) (fit_append (x:=10) (y:=16) actual1501at310 (fit_append (x:=10) (y:=6) actual1501at320 actual1501at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1501
