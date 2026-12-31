import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1402

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1402at0 : fitRange 14 0 2 c1402 0 10 = true := by decide +kernel
theorem actual1402at10 : fitRange 14 0 2 c1402 10 10 = true := by decide +kernel
theorem actual1402at20 : fitRange 14 0 2 c1402 20 10 = true := by decide +kernel
theorem actual1402at30 : fitRange 14 0 2 c1402 30 10 = true := by decide +kernel
theorem actual1402at40 : fitRange 14 0 2 c1402 40 10 = true := by decide +kernel
theorem actual1402at50 : fitRange 14 0 2 c1402 50 10 = true := by decide +kernel
theorem actual1402at60 : fitRange 14 0 2 c1402 60 10 = true := by decide +kernel
theorem actual1402at70 : fitRange 14 0 2 c1402 70 10 = true := by decide +kernel
theorem actual1402at80 : fitRange 14 0 2 c1402 80 10 = true := by decide +kernel
theorem actual1402at90 : fitRange 14 0 2 c1402 90 10 = true := by decide +kernel
theorem actual1402at100 : fitRange 14 0 2 c1402 100 10 = true := by decide +kernel
theorem actual1402at110 : fitRange 14 0 2 c1402 110 10 = true := by decide +kernel
theorem actual1402at120 : fitRange 14 0 2 c1402 120 10 = true := by decide +kernel
theorem actual1402at130 : fitRange 14 0 2 c1402 130 10 = true := by decide +kernel
theorem actual1402at140 : fitRange 14 0 2 c1402 140 10 = true := by decide +kernel
theorem actual1402at150 : fitRange 14 0 2 c1402 150 10 = true := by decide +kernel
theorem actual1402at160 : fitRange 14 0 2 c1402 160 10 = true := by decide +kernel
theorem actual1402at170 : fitRange 14 0 2 c1402 170 10 = true := by decide +kernel
theorem actual1402at180 : fitRange 14 0 2 c1402 180 10 = true := by decide +kernel
theorem actual1402at190 : fitRange 14 0 2 c1402 190 10 = true := by decide +kernel
theorem actual1402at200 : fitRange 14 0 2 c1402 200 10 = true := by decide +kernel
theorem actual1402at210 : fitRange 14 0 2 c1402 210 10 = true := by decide +kernel
theorem actual1402at220 : fitRange 14 0 2 c1402 220 10 = true := by decide +kernel
theorem actual1402at230 : fitRange 14 0 2 c1402 230 10 = true := by decide +kernel
theorem actual1402at240 : fitRange 14 0 2 c1402 240 10 = true := by decide +kernel
theorem actual1402at250 : fitRange 14 0 2 c1402 250 10 = true := by decide +kernel
theorem actual1402at260 : fitRange 14 0 2 c1402 260 10 = true := by decide +kernel
theorem actual1402at270 : fitRange 14 0 2 c1402 270 10 = true := by decide +kernel
theorem actual1402at280 : fitRange 14 0 2 c1402 280 10 = true := by decide +kernel
theorem actual1402at290 : fitRange 14 0 2 c1402 290 10 = true := by decide +kernel
theorem actual1402at300 : fitRange 14 0 2 c1402 300 10 = true := by decide +kernel
theorem actual1402at310 : fitRange 14 0 2 c1402 310 10 = true := by decide +kernel
theorem actual1402at320 : fitRange 14 0 2 c1402 320 10 = true := by decide +kernel
theorem actual1402at330 : fitRange 14 0 2 c1402 330 2 = true := by decide +kernel

theorem fitted1402 : Fitted 14 0 2 c1402 := by
  have h : central 14 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1402at0 actual1402at10) (fit_append (x:=10) (y:=10) actual1402at20 actual1402at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1402at40 actual1402at50) (fit_append (x:=10) (y:=10) actual1402at60 actual1402at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1402at80 actual1402at90) (fit_append (x:=10) (y:=10) actual1402at100 actual1402at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1402at120 actual1402at130) (fit_append (x:=10) (y:=20) actual1402at140 (fit_append (x:=10) (y:=10) actual1402at150 actual1402at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1402at170 actual1402at180) (fit_append (x:=10) (y:=10) actual1402at190 actual1402at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1402at210 actual1402at220) (fit_append (x:=10) (y:=10) actual1402at230 actual1402at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1402at250 actual1402at260) (fit_append (x:=10) (y:=10) actual1402at270 actual1402at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1402at290 actual1402at300) (fit_append (x:=10) (y:=12) actual1402at310 (fit_append (x:=10) (y:=2) actual1402at320 actual1402at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1402
