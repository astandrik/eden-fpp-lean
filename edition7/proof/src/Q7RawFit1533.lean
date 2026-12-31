import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1533

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1533at0 : fitRange 15 3 3 c1533 0 10 = true := by decide +kernel
theorem actual1533at10 : fitRange 15 3 3 c1533 10 10 = true := by decide +kernel
theorem actual1533at20 : fitRange 15 3 3 c1533 20 10 = true := by decide +kernel
theorem actual1533at30 : fitRange 15 3 3 c1533 30 10 = true := by decide +kernel
theorem actual1533at40 : fitRange 15 3 3 c1533 40 10 = true := by decide +kernel
theorem actual1533at50 : fitRange 15 3 3 c1533 50 10 = true := by decide +kernel
theorem actual1533at60 : fitRange 15 3 3 c1533 60 10 = true := by decide +kernel
theorem actual1533at70 : fitRange 15 3 3 c1533 70 10 = true := by decide +kernel
theorem actual1533at80 : fitRange 15 3 3 c1533 80 10 = true := by decide +kernel
theorem actual1533at90 : fitRange 15 3 3 c1533 90 10 = true := by decide +kernel
theorem actual1533at100 : fitRange 15 3 3 c1533 100 10 = true := by decide +kernel
theorem actual1533at110 : fitRange 15 3 3 c1533 110 10 = true := by decide +kernel
theorem actual1533at120 : fitRange 15 3 3 c1533 120 10 = true := by decide +kernel
theorem actual1533at130 : fitRange 15 3 3 c1533 130 10 = true := by decide +kernel
theorem actual1533at140 : fitRange 15 3 3 c1533 140 10 = true := by decide +kernel
theorem actual1533at150 : fitRange 15 3 3 c1533 150 10 = true := by decide +kernel
theorem actual1533at160 : fitRange 15 3 3 c1533 160 10 = true := by decide +kernel
theorem actual1533at170 : fitRange 15 3 3 c1533 170 10 = true := by decide +kernel
theorem actual1533at180 : fitRange 15 3 3 c1533 180 10 = true := by decide +kernel
theorem actual1533at190 : fitRange 15 3 3 c1533 190 10 = true := by decide +kernel
theorem actual1533at200 : fitRange 15 3 3 c1533 200 10 = true := by decide +kernel
theorem actual1533at210 : fitRange 15 3 3 c1533 210 10 = true := by decide +kernel
theorem actual1533at220 : fitRange 15 3 3 c1533 220 10 = true := by decide +kernel
theorem actual1533at230 : fitRange 15 3 3 c1533 230 10 = true := by decide +kernel
theorem actual1533at240 : fitRange 15 3 3 c1533 240 10 = true := by decide +kernel
theorem actual1533at250 : fitRange 15 3 3 c1533 250 10 = true := by decide +kernel
theorem actual1533at260 : fitRange 15 3 3 c1533 260 10 = true := by decide +kernel
theorem actual1533at270 : fitRange 15 3 3 c1533 270 10 = true := by decide +kernel
theorem actual1533at280 : fitRange 15 3 3 c1533 280 10 = true := by decide +kernel
theorem actual1533at290 : fitRange 15 3 3 c1533 290 10 = true := by decide +kernel
theorem actual1533at300 : fitRange 15 3 3 c1533 300 10 = true := by decide +kernel
theorem actual1533at310 : fitRange 15 3 3 c1533 310 10 = true := by decide +kernel
theorem actual1533at320 : fitRange 15 3 3 c1533 320 10 = true := by decide +kernel
theorem actual1533at330 : fitRange 15 3 3 c1533 330 6 = true := by decide +kernel

theorem fitted1533 : Fitted 15 3 3 c1533 := by
  have h : central 15 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1533at0 actual1533at10) (fit_append (x:=10) (y:=10) actual1533at20 actual1533at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1533at40 actual1533at50) (fit_append (x:=10) (y:=10) actual1533at60 actual1533at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1533at80 actual1533at90) (fit_append (x:=10) (y:=10) actual1533at100 actual1533at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1533at120 actual1533at130) (fit_append (x:=10) (y:=20) actual1533at140 (fit_append (x:=10) (y:=10) actual1533at150 actual1533at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1533at170 actual1533at180) (fit_append (x:=10) (y:=10) actual1533at190 actual1533at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1533at210 actual1533at220) (fit_append (x:=10) (y:=10) actual1533at230 actual1533at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1533at250 actual1533at260) (fit_append (x:=10) (y:=10) actual1533at270 actual1533at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1533at290 actual1533at300) (fit_append (x:=10) (y:=16) actual1533at310 (fit_append (x:=10) (y:=6) actual1533at320 actual1533at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1533
