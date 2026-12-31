import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1603

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1603at0 : fitRange 16 0 3 c1603 0 10 = true := by decide +kernel
theorem actual1603at10 : fitRange 16 0 3 c1603 10 10 = true := by decide +kernel
theorem actual1603at20 : fitRange 16 0 3 c1603 20 10 = true := by decide +kernel
theorem actual1603at30 : fitRange 16 0 3 c1603 30 10 = true := by decide +kernel
theorem actual1603at40 : fitRange 16 0 3 c1603 40 10 = true := by decide +kernel
theorem actual1603at50 : fitRange 16 0 3 c1603 50 10 = true := by decide +kernel
theorem actual1603at60 : fitRange 16 0 3 c1603 60 10 = true := by decide +kernel
theorem actual1603at70 : fitRange 16 0 3 c1603 70 10 = true := by decide +kernel
theorem actual1603at80 : fitRange 16 0 3 c1603 80 10 = true := by decide +kernel
theorem actual1603at90 : fitRange 16 0 3 c1603 90 10 = true := by decide +kernel
theorem actual1603at100 : fitRange 16 0 3 c1603 100 10 = true := by decide +kernel
theorem actual1603at110 : fitRange 16 0 3 c1603 110 10 = true := by decide +kernel
theorem actual1603at120 : fitRange 16 0 3 c1603 120 10 = true := by decide +kernel
theorem actual1603at130 : fitRange 16 0 3 c1603 130 10 = true := by decide +kernel
theorem actual1603at140 : fitRange 16 0 3 c1603 140 10 = true := by decide +kernel
theorem actual1603at150 : fitRange 16 0 3 c1603 150 10 = true := by decide +kernel
theorem actual1603at160 : fitRange 16 0 3 c1603 160 10 = true := by decide +kernel
theorem actual1603at170 : fitRange 16 0 3 c1603 170 10 = true := by decide +kernel
theorem actual1603at180 : fitRange 16 0 3 c1603 180 10 = true := by decide +kernel
theorem actual1603at190 : fitRange 16 0 3 c1603 190 10 = true := by decide +kernel
theorem actual1603at200 : fitRange 16 0 3 c1603 200 10 = true := by decide +kernel
theorem actual1603at210 : fitRange 16 0 3 c1603 210 10 = true := by decide +kernel
theorem actual1603at220 : fitRange 16 0 3 c1603 220 10 = true := by decide +kernel
theorem actual1603at230 : fitRange 16 0 3 c1603 230 10 = true := by decide +kernel
theorem actual1603at240 : fitRange 16 0 3 c1603 240 10 = true := by decide +kernel
theorem actual1603at250 : fitRange 16 0 3 c1603 250 10 = true := by decide +kernel
theorem actual1603at260 : fitRange 16 0 3 c1603 260 10 = true := by decide +kernel
theorem actual1603at270 : fitRange 16 0 3 c1603 270 10 = true := by decide +kernel
theorem actual1603at280 : fitRange 16 0 3 c1603 280 10 = true := by decide +kernel
theorem actual1603at290 : fitRange 16 0 3 c1603 290 10 = true := by decide +kernel
theorem actual1603at300 : fitRange 16 0 3 c1603 300 10 = true := by decide +kernel
theorem actual1603at310 : fitRange 16 0 3 c1603 310 10 = true := by decide +kernel
theorem actual1603at320 : fitRange 16 0 3 c1603 320 10 = true := by decide +kernel
theorem actual1603at330 : fitRange 16 0 3 c1603 330 10 = true := by decide +kernel

theorem fitted1603 : Fitted 16 0 3 c1603 := by
  have h : central 16 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=170) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1603at0 actual1603at10) (fit_append (x:=10) (y:=10) actual1603at20 actual1603at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1603at40 actual1603at50) (fit_append (x:=10) (y:=10) actual1603at60 actual1603at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1603at80 actual1603at90) (fit_append (x:=10) (y:=10) actual1603at100 actual1603at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1603at120 actual1603at130) (fit_append (x:=10) (y:=20) actual1603at140 (fit_append (x:=10) (y:=10) actual1603at150 actual1603at160))))) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1603at170 actual1603at180) (fit_append (x:=10) (y:=10) actual1603at190 actual1603at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1603at210 actual1603at220) (fit_append (x:=10) (y:=10) actual1603at230 actual1603at240))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1603at250 actual1603at260) (fit_append (x:=10) (y:=10) actual1603at270 actual1603at280)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1603at290 actual1603at300) (fit_append (x:=10) (y:=20) actual1603at310 (fit_append (x:=10) (y:=10) actual1603at320 actual1603at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1603
