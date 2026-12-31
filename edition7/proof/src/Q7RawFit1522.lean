import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1522

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1522at0 : fitRange 15 2 2 c1522 0 10 = true := by decide +kernel
theorem actual1522at10 : fitRange 15 2 2 c1522 10 10 = true := by decide +kernel
theorem actual1522at20 : fitRange 15 2 2 c1522 20 10 = true := by decide +kernel
theorem actual1522at30 : fitRange 15 2 2 c1522 30 10 = true := by decide +kernel
theorem actual1522at40 : fitRange 15 2 2 c1522 40 10 = true := by decide +kernel
theorem actual1522at50 : fitRange 15 2 2 c1522 50 10 = true := by decide +kernel
theorem actual1522at60 : fitRange 15 2 2 c1522 60 10 = true := by decide +kernel
theorem actual1522at70 : fitRange 15 2 2 c1522 70 10 = true := by decide +kernel
theorem actual1522at80 : fitRange 15 2 2 c1522 80 10 = true := by decide +kernel
theorem actual1522at90 : fitRange 15 2 2 c1522 90 10 = true := by decide +kernel
theorem actual1522at100 : fitRange 15 2 2 c1522 100 10 = true := by decide +kernel
theorem actual1522at110 : fitRange 15 2 2 c1522 110 10 = true := by decide +kernel
theorem actual1522at120 : fitRange 15 2 2 c1522 120 10 = true := by decide +kernel
theorem actual1522at130 : fitRange 15 2 2 c1522 130 10 = true := by decide +kernel
theorem actual1522at140 : fitRange 15 2 2 c1522 140 10 = true := by decide +kernel
theorem actual1522at150 : fitRange 15 2 2 c1522 150 10 = true := by decide +kernel
theorem actual1522at160 : fitRange 15 2 2 c1522 160 10 = true := by decide +kernel
theorem actual1522at170 : fitRange 15 2 2 c1522 170 10 = true := by decide +kernel
theorem actual1522at180 : fitRange 15 2 2 c1522 180 10 = true := by decide +kernel
theorem actual1522at190 : fitRange 15 2 2 c1522 190 10 = true := by decide +kernel
theorem actual1522at200 : fitRange 15 2 2 c1522 200 10 = true := by decide +kernel
theorem actual1522at210 : fitRange 15 2 2 c1522 210 10 = true := by decide +kernel
theorem actual1522at220 : fitRange 15 2 2 c1522 220 10 = true := by decide +kernel
theorem actual1522at230 : fitRange 15 2 2 c1522 230 10 = true := by decide +kernel
theorem actual1522at240 : fitRange 15 2 2 c1522 240 10 = true := by decide +kernel
theorem actual1522at250 : fitRange 15 2 2 c1522 250 10 = true := by decide +kernel
theorem actual1522at260 : fitRange 15 2 2 c1522 260 10 = true := by decide +kernel
theorem actual1522at270 : fitRange 15 2 2 c1522 270 10 = true := by decide +kernel
theorem actual1522at280 : fitRange 15 2 2 c1522 280 10 = true := by decide +kernel
theorem actual1522at290 : fitRange 15 2 2 c1522 290 10 = true := by decide +kernel
theorem actual1522at300 : fitRange 15 2 2 c1522 300 10 = true := by decide +kernel
theorem actual1522at310 : fitRange 15 2 2 c1522 310 10 = true := by decide +kernel
theorem actual1522at320 : fitRange 15 2 2 c1522 320 10 = true := by decide +kernel
theorem actual1522at330 : fitRange 15 2 2 c1522 330 6 = true := by decide +kernel

theorem fitted1522 : Fitted 15 2 2 c1522 := by
  have h : central 15 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1522at0 actual1522at10) (fit_append (x:=10) (y:=10) actual1522at20 actual1522at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1522at40 actual1522at50) (fit_append (x:=10) (y:=10) actual1522at60 actual1522at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1522at80 actual1522at90) (fit_append (x:=10) (y:=10) actual1522at100 actual1522at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1522at120 actual1522at130) (fit_append (x:=10) (y:=20) actual1522at140 (fit_append (x:=10) (y:=10) actual1522at150 actual1522at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1522at170 actual1522at180) (fit_append (x:=10) (y:=10) actual1522at190 actual1522at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1522at210 actual1522at220) (fit_append (x:=10) (y:=10) actual1522at230 actual1522at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1522at250 actual1522at260) (fit_append (x:=10) (y:=10) actual1522at270 actual1522at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1522at290 actual1522at300) (fit_append (x:=10) (y:=16) actual1522at310 (fit_append (x:=10) (y:=6) actual1522at320 actual1522at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1522
