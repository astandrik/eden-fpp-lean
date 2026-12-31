import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1602

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1602at0 : fitRange 16 0 2 c1602 0 10 = true := by decide +kernel
theorem actual1602at10 : fitRange 16 0 2 c1602 10 10 = true := by decide +kernel
theorem actual1602at20 : fitRange 16 0 2 c1602 20 10 = true := by decide +kernel
theorem actual1602at30 : fitRange 16 0 2 c1602 30 10 = true := by decide +kernel
theorem actual1602at40 : fitRange 16 0 2 c1602 40 10 = true := by decide +kernel
theorem actual1602at50 : fitRange 16 0 2 c1602 50 10 = true := by decide +kernel
theorem actual1602at60 : fitRange 16 0 2 c1602 60 10 = true := by decide +kernel
theorem actual1602at70 : fitRange 16 0 2 c1602 70 10 = true := by decide +kernel
theorem actual1602at80 : fitRange 16 0 2 c1602 80 10 = true := by decide +kernel
theorem actual1602at90 : fitRange 16 0 2 c1602 90 10 = true := by decide +kernel
theorem actual1602at100 : fitRange 16 0 2 c1602 100 10 = true := by decide +kernel
theorem actual1602at110 : fitRange 16 0 2 c1602 110 10 = true := by decide +kernel
theorem actual1602at120 : fitRange 16 0 2 c1602 120 10 = true := by decide +kernel
theorem actual1602at130 : fitRange 16 0 2 c1602 130 10 = true := by decide +kernel
theorem actual1602at140 : fitRange 16 0 2 c1602 140 10 = true := by decide +kernel
theorem actual1602at150 : fitRange 16 0 2 c1602 150 10 = true := by decide +kernel
theorem actual1602at160 : fitRange 16 0 2 c1602 160 10 = true := by decide +kernel
theorem actual1602at170 : fitRange 16 0 2 c1602 170 10 = true := by decide +kernel
theorem actual1602at180 : fitRange 16 0 2 c1602 180 10 = true := by decide +kernel
theorem actual1602at190 : fitRange 16 0 2 c1602 190 10 = true := by decide +kernel
theorem actual1602at200 : fitRange 16 0 2 c1602 200 10 = true := by decide +kernel
theorem actual1602at210 : fitRange 16 0 2 c1602 210 10 = true := by decide +kernel
theorem actual1602at220 : fitRange 16 0 2 c1602 220 10 = true := by decide +kernel
theorem actual1602at230 : fitRange 16 0 2 c1602 230 10 = true := by decide +kernel
theorem actual1602at240 : fitRange 16 0 2 c1602 240 10 = true := by decide +kernel
theorem actual1602at250 : fitRange 16 0 2 c1602 250 10 = true := by decide +kernel
theorem actual1602at260 : fitRange 16 0 2 c1602 260 10 = true := by decide +kernel
theorem actual1602at270 : fitRange 16 0 2 c1602 270 10 = true := by decide +kernel
theorem actual1602at280 : fitRange 16 0 2 c1602 280 10 = true := by decide +kernel
theorem actual1602at290 : fitRange 16 0 2 c1602 290 10 = true := by decide +kernel
theorem actual1602at300 : fitRange 16 0 2 c1602 300 10 = true := by decide +kernel
theorem actual1602at310 : fitRange 16 0 2 c1602 310 10 = true := by decide +kernel
theorem actual1602at320 : fitRange 16 0 2 c1602 320 10 = true := by decide +kernel
theorem actual1602at330 : fitRange 16 0 2 c1602 330 10 = true := by decide +kernel

theorem fitted1602 : Fitted 16 0 2 c1602 := by
  have h : central 16 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=170) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1602at0 actual1602at10) (fit_append (x:=10) (y:=10) actual1602at20 actual1602at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1602at40 actual1602at50) (fit_append (x:=10) (y:=10) actual1602at60 actual1602at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1602at80 actual1602at90) (fit_append (x:=10) (y:=10) actual1602at100 actual1602at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1602at120 actual1602at130) (fit_append (x:=10) (y:=20) actual1602at140 (fit_append (x:=10) (y:=10) actual1602at150 actual1602at160))))) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1602at170 actual1602at180) (fit_append (x:=10) (y:=10) actual1602at190 actual1602at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1602at210 actual1602at220) (fit_append (x:=10) (y:=10) actual1602at230 actual1602at240))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1602at250 actual1602at260) (fit_append (x:=10) (y:=10) actual1602at270 actual1602at280)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1602at290 actual1602at300) (fit_append (x:=10) (y:=20) actual1602at310 (fit_append (x:=10) (y:=10) actual1602at320 actual1602at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1602
