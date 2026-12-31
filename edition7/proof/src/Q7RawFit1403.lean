import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1403

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1403at0 : fitRange 14 0 3 c1403 0 10 = true := by decide +kernel
theorem actual1403at10 : fitRange 14 0 3 c1403 10 10 = true := by decide +kernel
theorem actual1403at20 : fitRange 14 0 3 c1403 20 10 = true := by decide +kernel
theorem actual1403at30 : fitRange 14 0 3 c1403 30 10 = true := by decide +kernel
theorem actual1403at40 : fitRange 14 0 3 c1403 40 10 = true := by decide +kernel
theorem actual1403at50 : fitRange 14 0 3 c1403 50 10 = true := by decide +kernel
theorem actual1403at60 : fitRange 14 0 3 c1403 60 10 = true := by decide +kernel
theorem actual1403at70 : fitRange 14 0 3 c1403 70 10 = true := by decide +kernel
theorem actual1403at80 : fitRange 14 0 3 c1403 80 10 = true := by decide +kernel
theorem actual1403at90 : fitRange 14 0 3 c1403 90 10 = true := by decide +kernel
theorem actual1403at100 : fitRange 14 0 3 c1403 100 10 = true := by decide +kernel
theorem actual1403at110 : fitRange 14 0 3 c1403 110 10 = true := by decide +kernel
theorem actual1403at120 : fitRange 14 0 3 c1403 120 10 = true := by decide +kernel
theorem actual1403at130 : fitRange 14 0 3 c1403 130 10 = true := by decide +kernel
theorem actual1403at140 : fitRange 14 0 3 c1403 140 10 = true := by decide +kernel
theorem actual1403at150 : fitRange 14 0 3 c1403 150 10 = true := by decide +kernel
theorem actual1403at160 : fitRange 14 0 3 c1403 160 10 = true := by decide +kernel
theorem actual1403at170 : fitRange 14 0 3 c1403 170 10 = true := by decide +kernel
theorem actual1403at180 : fitRange 14 0 3 c1403 180 10 = true := by decide +kernel
theorem actual1403at190 : fitRange 14 0 3 c1403 190 10 = true := by decide +kernel
theorem actual1403at200 : fitRange 14 0 3 c1403 200 10 = true := by decide +kernel
theorem actual1403at210 : fitRange 14 0 3 c1403 210 10 = true := by decide +kernel
theorem actual1403at220 : fitRange 14 0 3 c1403 220 10 = true := by decide +kernel
theorem actual1403at230 : fitRange 14 0 3 c1403 230 10 = true := by decide +kernel
theorem actual1403at240 : fitRange 14 0 3 c1403 240 10 = true := by decide +kernel
theorem actual1403at250 : fitRange 14 0 3 c1403 250 10 = true := by decide +kernel
theorem actual1403at260 : fitRange 14 0 3 c1403 260 10 = true := by decide +kernel
theorem actual1403at270 : fitRange 14 0 3 c1403 270 10 = true := by decide +kernel
theorem actual1403at280 : fitRange 14 0 3 c1403 280 10 = true := by decide +kernel
theorem actual1403at290 : fitRange 14 0 3 c1403 290 10 = true := by decide +kernel
theorem actual1403at300 : fitRange 14 0 3 c1403 300 10 = true := by decide +kernel
theorem actual1403at310 : fitRange 14 0 3 c1403 310 10 = true := by decide +kernel
theorem actual1403at320 : fitRange 14 0 3 c1403 320 10 = true := by decide +kernel
theorem actual1403at330 : fitRange 14 0 3 c1403 330 2 = true := by decide +kernel

theorem fitted1403 : Fitted 14 0 3 c1403 := by
  have h : central 14 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=162) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1403at0 actual1403at10) (fit_append (x:=10) (y:=10) actual1403at20 actual1403at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1403at40 actual1403at50) (fit_append (x:=10) (y:=10) actual1403at60 actual1403at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1403at80 actual1403at90) (fit_append (x:=10) (y:=10) actual1403at100 actual1403at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1403at120 actual1403at130) (fit_append (x:=10) (y:=20) actual1403at140 (fit_append (x:=10) (y:=10) actual1403at150 actual1403at160))))) (fit_append (x:=80) (y:=82) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1403at170 actual1403at180) (fit_append (x:=10) (y:=10) actual1403at190 actual1403at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1403at210 actual1403at220) (fit_append (x:=10) (y:=10) actual1403at230 actual1403at240))) (fit_append (x:=40) (y:=42) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1403at250 actual1403at260) (fit_append (x:=10) (y:=10) actual1403at270 actual1403at280)) (fit_append (x:=20) (y:=22) (fit_append (x:=10) (y:=10) actual1403at290 actual1403at300) (fit_append (x:=10) (y:=12) actual1403at310 (fit_append (x:=10) (y:=2) actual1403at320 actual1403at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1403
