import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1502

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1502at0 : fitRange 15 0 2 c1502 0 10 = true := by decide +kernel
theorem actual1502at10 : fitRange 15 0 2 c1502 10 10 = true := by decide +kernel
theorem actual1502at20 : fitRange 15 0 2 c1502 20 10 = true := by decide +kernel
theorem actual1502at30 : fitRange 15 0 2 c1502 30 10 = true := by decide +kernel
theorem actual1502at40 : fitRange 15 0 2 c1502 40 10 = true := by decide +kernel
theorem actual1502at50 : fitRange 15 0 2 c1502 50 10 = true := by decide +kernel
theorem actual1502at60 : fitRange 15 0 2 c1502 60 10 = true := by decide +kernel
theorem actual1502at70 : fitRange 15 0 2 c1502 70 10 = true := by decide +kernel
theorem actual1502at80 : fitRange 15 0 2 c1502 80 10 = true := by decide +kernel
theorem actual1502at90 : fitRange 15 0 2 c1502 90 10 = true := by decide +kernel
theorem actual1502at100 : fitRange 15 0 2 c1502 100 10 = true := by decide +kernel
theorem actual1502at110 : fitRange 15 0 2 c1502 110 10 = true := by decide +kernel
theorem actual1502at120 : fitRange 15 0 2 c1502 120 10 = true := by decide +kernel
theorem actual1502at130 : fitRange 15 0 2 c1502 130 10 = true := by decide +kernel
theorem actual1502at140 : fitRange 15 0 2 c1502 140 10 = true := by decide +kernel
theorem actual1502at150 : fitRange 15 0 2 c1502 150 10 = true := by decide +kernel
theorem actual1502at160 : fitRange 15 0 2 c1502 160 10 = true := by decide +kernel
theorem actual1502at170 : fitRange 15 0 2 c1502 170 10 = true := by decide +kernel
theorem actual1502at180 : fitRange 15 0 2 c1502 180 10 = true := by decide +kernel
theorem actual1502at190 : fitRange 15 0 2 c1502 190 10 = true := by decide +kernel
theorem actual1502at200 : fitRange 15 0 2 c1502 200 10 = true := by decide +kernel
theorem actual1502at210 : fitRange 15 0 2 c1502 210 10 = true := by decide +kernel
theorem actual1502at220 : fitRange 15 0 2 c1502 220 10 = true := by decide +kernel
theorem actual1502at230 : fitRange 15 0 2 c1502 230 10 = true := by decide +kernel
theorem actual1502at240 : fitRange 15 0 2 c1502 240 10 = true := by decide +kernel
theorem actual1502at250 : fitRange 15 0 2 c1502 250 10 = true := by decide +kernel
theorem actual1502at260 : fitRange 15 0 2 c1502 260 10 = true := by decide +kernel
theorem actual1502at270 : fitRange 15 0 2 c1502 270 10 = true := by decide +kernel
theorem actual1502at280 : fitRange 15 0 2 c1502 280 10 = true := by decide +kernel
theorem actual1502at290 : fitRange 15 0 2 c1502 290 10 = true := by decide +kernel
theorem actual1502at300 : fitRange 15 0 2 c1502 300 10 = true := by decide +kernel
theorem actual1502at310 : fitRange 15 0 2 c1502 310 10 = true := by decide +kernel
theorem actual1502at320 : fitRange 15 0 2 c1502 320 10 = true := by decide +kernel
theorem actual1502at330 : fitRange 15 0 2 c1502 330 6 = true := by decide +kernel

theorem fitted1502 : Fitted 15 0 2 c1502 := by
  have h : central 15 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=166) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1502at0 actual1502at10) (fit_append (x:=10) (y:=10) actual1502at20 actual1502at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1502at40 actual1502at50) (fit_append (x:=10) (y:=10) actual1502at60 actual1502at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1502at80 actual1502at90) (fit_append (x:=10) (y:=10) actual1502at100 actual1502at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1502at120 actual1502at130) (fit_append (x:=10) (y:=20) actual1502at140 (fit_append (x:=10) (y:=10) actual1502at150 actual1502at160))))) (fit_append (x:=80) (y:=86) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1502at170 actual1502at180) (fit_append (x:=10) (y:=10) actual1502at190 actual1502at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1502at210 actual1502at220) (fit_append (x:=10) (y:=10) actual1502at230 actual1502at240))) (fit_append (x:=40) (y:=46) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1502at250 actual1502at260) (fit_append (x:=10) (y:=10) actual1502at270 actual1502at280)) (fit_append (x:=20) (y:=26) (fit_append (x:=10) (y:=10) actual1502at290 actual1502at300) (fit_append (x:=10) (y:=16) actual1502at310 (fit_append (x:=10) (y:=6) actual1502at320 actual1502at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1502
