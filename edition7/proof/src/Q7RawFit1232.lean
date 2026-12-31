import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1232

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1232at0 : fitRange 12 3 2 c1232 0 10 = true := by decide +kernel
theorem actual1232at10 : fitRange 12 3 2 c1232 10 10 = true := by decide +kernel
theorem actual1232at20 : fitRange 12 3 2 c1232 20 10 = true := by decide +kernel
theorem actual1232at30 : fitRange 12 3 2 c1232 30 10 = true := by decide +kernel
theorem actual1232at40 : fitRange 12 3 2 c1232 40 10 = true := by decide +kernel
theorem actual1232at50 : fitRange 12 3 2 c1232 50 10 = true := by decide +kernel
theorem actual1232at60 : fitRange 12 3 2 c1232 60 10 = true := by decide +kernel
theorem actual1232at70 : fitRange 12 3 2 c1232 70 10 = true := by decide +kernel
theorem actual1232at80 : fitRange 12 3 2 c1232 80 10 = true := by decide +kernel
theorem actual1232at90 : fitRange 12 3 2 c1232 90 10 = true := by decide +kernel
theorem actual1232at100 : fitRange 12 3 2 c1232 100 10 = true := by decide +kernel
theorem actual1232at110 : fitRange 12 3 2 c1232 110 10 = true := by decide +kernel
theorem actual1232at120 : fitRange 12 3 2 c1232 120 10 = true := by decide +kernel
theorem actual1232at130 : fitRange 12 3 2 c1232 130 10 = true := by decide +kernel
theorem actual1232at140 : fitRange 12 3 2 c1232 140 10 = true := by decide +kernel
theorem actual1232at150 : fitRange 12 3 2 c1232 150 10 = true := by decide +kernel
theorem actual1232at160 : fitRange 12 3 2 c1232 160 10 = true := by decide +kernel
theorem actual1232at170 : fitRange 12 3 2 c1232 170 10 = true := by decide +kernel
theorem actual1232at180 : fitRange 12 3 2 c1232 180 10 = true := by decide +kernel
theorem actual1232at190 : fitRange 12 3 2 c1232 190 10 = true := by decide +kernel
theorem actual1232at200 : fitRange 12 3 2 c1232 200 10 = true := by decide +kernel
theorem actual1232at210 : fitRange 12 3 2 c1232 210 10 = true := by decide +kernel
theorem actual1232at220 : fitRange 12 3 2 c1232 220 10 = true := by decide +kernel
theorem actual1232at230 : fitRange 12 3 2 c1232 230 10 = true := by decide +kernel
theorem actual1232at240 : fitRange 12 3 2 c1232 240 10 = true := by decide +kernel
theorem actual1232at250 : fitRange 12 3 2 c1232 250 10 = true := by decide +kernel
theorem actual1232at260 : fitRange 12 3 2 c1232 260 10 = true := by decide +kernel
theorem actual1232at270 : fitRange 12 3 2 c1232 270 10 = true := by decide +kernel
theorem actual1232at280 : fitRange 12 3 2 c1232 280 10 = true := by decide +kernel
theorem actual1232at290 : fitRange 12 3 2 c1232 290 10 = true := by decide +kernel
theorem actual1232at300 : fitRange 12 3 2 c1232 300 10 = true := by decide +kernel
theorem actual1232at310 : fitRange 12 3 2 c1232 310 10 = true := by decide +kernel
theorem actual1232at320 : fitRange 12 3 2 c1232 320 4 = true := by decide +kernel

theorem fitted1232 : Fitted 12 3 2 c1232 := by
  have h : central 12 3 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1232at0 actual1232at10) (fit_append (x:=10) (y:=10) actual1232at20 actual1232at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1232at40 actual1232at50) (fit_append (x:=10) (y:=10) actual1232at60 actual1232at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1232at80 actual1232at90) (fit_append (x:=10) (y:=10) actual1232at100 actual1232at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1232at120 actual1232at130) (fit_append (x:=10) (y:=10) actual1232at140 actual1232at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1232at160 actual1232at170) (fit_append (x:=10) (y:=10) actual1232at180 actual1232at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1232at200 actual1232at210) (fit_append (x:=10) (y:=10) actual1232at220 actual1232at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1232at240 actual1232at250) (fit_append (x:=10) (y:=10) actual1232at260 actual1232at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1232at280 actual1232at290) (fit_append (x:=10) (y:=14) actual1232at300 (fit_append (x:=10) (y:=4) actual1232at310 actual1232at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1232
