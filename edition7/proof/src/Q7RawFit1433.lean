import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1433

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1433at0 : fitRange 14 3 3 c1433 0 10 = true := by decide +kernel
theorem actual1433at10 : fitRange 14 3 3 c1433 10 10 = true := by decide +kernel
theorem actual1433at20 : fitRange 14 3 3 c1433 20 10 = true := by decide +kernel
theorem actual1433at30 : fitRange 14 3 3 c1433 30 10 = true := by decide +kernel
theorem actual1433at40 : fitRange 14 3 3 c1433 40 10 = true := by decide +kernel
theorem actual1433at50 : fitRange 14 3 3 c1433 50 10 = true := by decide +kernel
theorem actual1433at60 : fitRange 14 3 3 c1433 60 10 = true := by decide +kernel
theorem actual1433at70 : fitRange 14 3 3 c1433 70 10 = true := by decide +kernel
theorem actual1433at80 : fitRange 14 3 3 c1433 80 10 = true := by decide +kernel
theorem actual1433at90 : fitRange 14 3 3 c1433 90 10 = true := by decide +kernel
theorem actual1433at100 : fitRange 14 3 3 c1433 100 10 = true := by decide +kernel
theorem actual1433at110 : fitRange 14 3 3 c1433 110 10 = true := by decide +kernel
theorem actual1433at120 : fitRange 14 3 3 c1433 120 10 = true := by decide +kernel
theorem actual1433at130 : fitRange 14 3 3 c1433 130 10 = true := by decide +kernel
theorem actual1433at140 : fitRange 14 3 3 c1433 140 10 = true := by decide +kernel
theorem actual1433at150 : fitRange 14 3 3 c1433 150 10 = true := by decide +kernel
theorem actual1433at160 : fitRange 14 3 3 c1433 160 10 = true := by decide +kernel
theorem actual1433at170 : fitRange 14 3 3 c1433 170 10 = true := by decide +kernel
theorem actual1433at180 : fitRange 14 3 3 c1433 180 10 = true := by decide +kernel
theorem actual1433at190 : fitRange 14 3 3 c1433 190 10 = true := by decide +kernel
theorem actual1433at200 : fitRange 14 3 3 c1433 200 10 = true := by decide +kernel
theorem actual1433at210 : fitRange 14 3 3 c1433 210 10 = true := by decide +kernel
theorem actual1433at220 : fitRange 14 3 3 c1433 220 10 = true := by decide +kernel
theorem actual1433at230 : fitRange 14 3 3 c1433 230 10 = true := by decide +kernel
theorem actual1433at240 : fitRange 14 3 3 c1433 240 10 = true := by decide +kernel
theorem actual1433at250 : fitRange 14 3 3 c1433 250 10 = true := by decide +kernel
theorem actual1433at260 : fitRange 14 3 3 c1433 260 10 = true := by decide +kernel
theorem actual1433at270 : fitRange 14 3 3 c1433 270 10 = true := by decide +kernel
theorem actual1433at280 : fitRange 14 3 3 c1433 280 10 = true := by decide +kernel
theorem actual1433at290 : fitRange 14 3 3 c1433 290 10 = true := by decide +kernel
theorem actual1433at300 : fitRange 14 3 3 c1433 300 10 = true := by decide +kernel
theorem actual1433at310 : fitRange 14 3 3 c1433 310 10 = true := by decide +kernel
theorem actual1433at320 : fitRange 14 3 3 c1433 320 10 = true := by decide +kernel
theorem actual1433at330 : fitRange 14 3 3 c1433 330 2 = true := by decide +kernel

theorem fitted1433 : Fitted 14 3 3 c1433 := by
  have h : central 14 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1433at0 actual1433at10) (fit_append (x:=10) (y:=10) actual1433at20 actual1433at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1433at40 actual1433at50) (fit_append (x:=10) (y:=10) actual1433at60 actual1433at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1433at80 actual1433at90) (fit_append (x:=10) (y:=10) actual1433at100 actual1433at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1433at120 actual1433at130) (fit_append (x:=10) (y:=20) actual1433at140 (fit_append (x:=10) (y:=10) actual1433at150 actual1433at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1433at170 actual1433at180) (fit_append (x:=10) (y:=10) actual1433at190 actual1433at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1433at210 actual1433at220) (fit_append (x:=10) (y:=10) actual1433at230 actual1433at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1433at250 actual1433at260) (fit_append (x:=10) (y:=10) actual1433at270 actual1433at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1433at290 actual1433at300) (fit_append (x:=10) (y:=12) actual1433at310 (fit_append (x:=10) (y:=2) actual1433at320 actual1433at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1433
