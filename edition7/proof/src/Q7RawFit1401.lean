import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1401

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1401at0 : fitRange 14 0 1 c1401 0 10 = true := by decide +kernel
theorem actual1401at10 : fitRange 14 0 1 c1401 10 10 = true := by decide +kernel
theorem actual1401at20 : fitRange 14 0 1 c1401 20 10 = true := by decide +kernel
theorem actual1401at30 : fitRange 14 0 1 c1401 30 10 = true := by decide +kernel
theorem actual1401at40 : fitRange 14 0 1 c1401 40 10 = true := by decide +kernel
theorem actual1401at50 : fitRange 14 0 1 c1401 50 10 = true := by decide +kernel
theorem actual1401at60 : fitRange 14 0 1 c1401 60 10 = true := by decide +kernel
theorem actual1401at70 : fitRange 14 0 1 c1401 70 10 = true := by decide +kernel
theorem actual1401at80 : fitRange 14 0 1 c1401 80 10 = true := by decide +kernel
theorem actual1401at90 : fitRange 14 0 1 c1401 90 10 = true := by decide +kernel
theorem actual1401at100 : fitRange 14 0 1 c1401 100 10 = true := by decide +kernel
theorem actual1401at110 : fitRange 14 0 1 c1401 110 10 = true := by decide +kernel
theorem actual1401at120 : fitRange 14 0 1 c1401 120 10 = true := by decide +kernel
theorem actual1401at130 : fitRange 14 0 1 c1401 130 10 = true := by decide +kernel
theorem actual1401at140 : fitRange 14 0 1 c1401 140 10 = true := by decide +kernel
theorem actual1401at150 : fitRange 14 0 1 c1401 150 10 = true := by decide +kernel
theorem actual1401at160 : fitRange 14 0 1 c1401 160 10 = true := by decide +kernel
theorem actual1401at170 : fitRange 14 0 1 c1401 170 10 = true := by decide +kernel
theorem actual1401at180 : fitRange 14 0 1 c1401 180 10 = true := by decide +kernel
theorem actual1401at190 : fitRange 14 0 1 c1401 190 10 = true := by decide +kernel
theorem actual1401at200 : fitRange 14 0 1 c1401 200 10 = true := by decide +kernel
theorem actual1401at210 : fitRange 14 0 1 c1401 210 10 = true := by decide +kernel
theorem actual1401at220 : fitRange 14 0 1 c1401 220 10 = true := by decide +kernel
theorem actual1401at230 : fitRange 14 0 1 c1401 230 10 = true := by decide +kernel
theorem actual1401at240 : fitRange 14 0 1 c1401 240 10 = true := by decide +kernel
theorem actual1401at250 : fitRange 14 0 1 c1401 250 10 = true := by decide +kernel
theorem actual1401at260 : fitRange 14 0 1 c1401 260 10 = true := by decide +kernel
theorem actual1401at270 : fitRange 14 0 1 c1401 270 10 = true := by decide +kernel
theorem actual1401at280 : fitRange 14 0 1 c1401 280 10 = true := by decide +kernel
theorem actual1401at290 : fitRange 14 0 1 c1401 290 10 = true := by decide +kernel
theorem actual1401at300 : fitRange 14 0 1 c1401 300 10 = true := by decide +kernel
theorem actual1401at310 : fitRange 14 0 1 c1401 310 10 = true := by decide +kernel
theorem actual1401at320 : fitRange 14 0 1 c1401 320 10 = true := by decide +kernel
theorem actual1401at330 : fitRange 14 0 1 c1401 330 2 = true := by decide +kernel

theorem fitted1401 : Fitted 14 0 1 c1401 := by
  have h : central 14 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1401at0 actual1401at10) (fit_append (x:=10) (y:=10) actual1401at20 actual1401at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1401at40 actual1401at50) (fit_append (x:=10) (y:=10) actual1401at60 actual1401at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1401at80 actual1401at90) (fit_append (x:=10) (y:=10) actual1401at100 actual1401at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1401at120 actual1401at130) (fit_append (x:=10) (y:=20) actual1401at140 (fit_append (x:=10) (y:=10) actual1401at150 actual1401at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1401at170 actual1401at180) (fit_append (x:=10) (y:=10) actual1401at190 actual1401at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1401at210 actual1401at220) (fit_append (x:=10) (y:=10) actual1401at230 actual1401at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1401at250 actual1401at260) (fit_append (x:=10) (y:=10) actual1401at270 actual1401at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1401at290 actual1401at300) (fit_append (x:=10) (y:=12) actual1401at310 (fit_append (x:=10) (y:=2) actual1401at320 actual1401at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1401
