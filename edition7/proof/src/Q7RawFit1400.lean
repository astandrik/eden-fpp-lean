import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1400

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1400at0 : fitRange 14 0 0 c1400 0 10 = true := by decide +kernel
theorem actual1400at10 : fitRange 14 0 0 c1400 10 10 = true := by decide +kernel
theorem actual1400at20 : fitRange 14 0 0 c1400 20 10 = true := by decide +kernel
theorem actual1400at30 : fitRange 14 0 0 c1400 30 10 = true := by decide +kernel
theorem actual1400at40 : fitRange 14 0 0 c1400 40 10 = true := by decide +kernel
theorem actual1400at50 : fitRange 14 0 0 c1400 50 10 = true := by decide +kernel
theorem actual1400at60 : fitRange 14 0 0 c1400 60 10 = true := by decide +kernel
theorem actual1400at70 : fitRange 14 0 0 c1400 70 10 = true := by decide +kernel
theorem actual1400at80 : fitRange 14 0 0 c1400 80 10 = true := by decide +kernel
theorem actual1400at90 : fitRange 14 0 0 c1400 90 10 = true := by decide +kernel
theorem actual1400at100 : fitRange 14 0 0 c1400 100 10 = true := by decide +kernel
theorem actual1400at110 : fitRange 14 0 0 c1400 110 10 = true := by decide +kernel
theorem actual1400at120 : fitRange 14 0 0 c1400 120 10 = true := by decide +kernel
theorem actual1400at130 : fitRange 14 0 0 c1400 130 10 = true := by decide +kernel
theorem actual1400at140 : fitRange 14 0 0 c1400 140 10 = true := by decide +kernel
theorem actual1400at150 : fitRange 14 0 0 c1400 150 10 = true := by decide +kernel
theorem actual1400at160 : fitRange 14 0 0 c1400 160 10 = true := by decide +kernel
theorem actual1400at170 : fitRange 14 0 0 c1400 170 10 = true := by decide +kernel
theorem actual1400at180 : fitRange 14 0 0 c1400 180 10 = true := by decide +kernel
theorem actual1400at190 : fitRange 14 0 0 c1400 190 10 = true := by decide +kernel
theorem actual1400at200 : fitRange 14 0 0 c1400 200 10 = true := by decide +kernel
theorem actual1400at210 : fitRange 14 0 0 c1400 210 10 = true := by decide +kernel
theorem actual1400at220 : fitRange 14 0 0 c1400 220 10 = true := by decide +kernel
theorem actual1400at230 : fitRange 14 0 0 c1400 230 10 = true := by decide +kernel
theorem actual1400at240 : fitRange 14 0 0 c1400 240 10 = true := by decide +kernel
theorem actual1400at250 : fitRange 14 0 0 c1400 250 10 = true := by decide +kernel
theorem actual1400at260 : fitRange 14 0 0 c1400 260 10 = true := by decide +kernel
theorem actual1400at270 : fitRange 14 0 0 c1400 270 10 = true := by decide +kernel
theorem actual1400at280 : fitRange 14 0 0 c1400 280 10 = true := by decide +kernel
theorem actual1400at290 : fitRange 14 0 0 c1400 290 10 = true := by decide +kernel
theorem actual1400at300 : fitRange 14 0 0 c1400 300 10 = true := by decide +kernel
theorem actual1400at310 : fitRange 14 0 0 c1400 310 10 = true := by decide +kernel
theorem actual1400at320 : fitRange 14 0 0 c1400 320 10 = true := by decide +kernel
theorem actual1400at330 : fitRange 14 0 0 c1400 330 2 = true := by decide +kernel

theorem fitted1400 : Fitted 14 0 0 c1400 := by
  have h : central 14 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1400at0 actual1400at10) (fit_append (x:=10) (y:=10) actual1400at20 actual1400at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1400at40 actual1400at50) (fit_append (x:=10) (y:=10) actual1400at60 actual1400at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1400at80 actual1400at90) (fit_append (x:=10) (y:=10) actual1400at100 actual1400at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1400at120 actual1400at130) (fit_append (x:=10) (y:=20) actual1400at140 (fit_append (x:=10) (y:=10) actual1400at150 actual1400at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1400at170 actual1400at180) (fit_append (x:=10) (y:=10) actual1400at190 actual1400at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1400at210 actual1400at220) (fit_append (x:=10) (y:=10) actual1400at230 actual1400at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1400at250 actual1400at260) (fit_append (x:=10) (y:=10) actual1400at270 actual1400at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1400at290 actual1400at300) (fit_append (x:=10) (y:=12) actual1400at310 (fit_append (x:=10) (y:=2) actual1400at320 actual1400at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1400
