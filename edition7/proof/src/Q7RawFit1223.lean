import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1223

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1223at0 : fitRange 12 2 3 c1223 0 10 = true := by decide +kernel
theorem actual1223at10 : fitRange 12 2 3 c1223 10 10 = true := by decide +kernel
theorem actual1223at20 : fitRange 12 2 3 c1223 20 10 = true := by decide +kernel
theorem actual1223at30 : fitRange 12 2 3 c1223 30 10 = true := by decide +kernel
theorem actual1223at40 : fitRange 12 2 3 c1223 40 10 = true := by decide +kernel
theorem actual1223at50 : fitRange 12 2 3 c1223 50 10 = true := by decide +kernel
theorem actual1223at60 : fitRange 12 2 3 c1223 60 10 = true := by decide +kernel
theorem actual1223at70 : fitRange 12 2 3 c1223 70 10 = true := by decide +kernel
theorem actual1223at80 : fitRange 12 2 3 c1223 80 10 = true := by decide +kernel
theorem actual1223at90 : fitRange 12 2 3 c1223 90 10 = true := by decide +kernel
theorem actual1223at100 : fitRange 12 2 3 c1223 100 10 = true := by decide +kernel
theorem actual1223at110 : fitRange 12 2 3 c1223 110 10 = true := by decide +kernel
theorem actual1223at120 : fitRange 12 2 3 c1223 120 10 = true := by decide +kernel
theorem actual1223at130 : fitRange 12 2 3 c1223 130 10 = true := by decide +kernel
theorem actual1223at140 : fitRange 12 2 3 c1223 140 10 = true := by decide +kernel
theorem actual1223at150 : fitRange 12 2 3 c1223 150 10 = true := by decide +kernel
theorem actual1223at160 : fitRange 12 2 3 c1223 160 10 = true := by decide +kernel
theorem actual1223at170 : fitRange 12 2 3 c1223 170 10 = true := by decide +kernel
theorem actual1223at180 : fitRange 12 2 3 c1223 180 10 = true := by decide +kernel
theorem actual1223at190 : fitRange 12 2 3 c1223 190 10 = true := by decide +kernel
theorem actual1223at200 : fitRange 12 2 3 c1223 200 10 = true := by decide +kernel
theorem actual1223at210 : fitRange 12 2 3 c1223 210 10 = true := by decide +kernel
theorem actual1223at220 : fitRange 12 2 3 c1223 220 10 = true := by decide +kernel
theorem actual1223at230 : fitRange 12 2 3 c1223 230 10 = true := by decide +kernel
theorem actual1223at240 : fitRange 12 2 3 c1223 240 10 = true := by decide +kernel
theorem actual1223at250 : fitRange 12 2 3 c1223 250 10 = true := by decide +kernel
theorem actual1223at260 : fitRange 12 2 3 c1223 260 10 = true := by decide +kernel
theorem actual1223at270 : fitRange 12 2 3 c1223 270 10 = true := by decide +kernel
theorem actual1223at280 : fitRange 12 2 3 c1223 280 10 = true := by decide +kernel
theorem actual1223at290 : fitRange 12 2 3 c1223 290 10 = true := by decide +kernel
theorem actual1223at300 : fitRange 12 2 3 c1223 300 10 = true := by decide +kernel
theorem actual1223at310 : fitRange 12 2 3 c1223 310 10 = true := by decide +kernel
theorem actual1223at320 : fitRange 12 2 3 c1223 320 4 = true := by decide +kernel

theorem fitted1223 : Fitted 12 2 3 c1223 := by
  have h : central 12 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1223at0 actual1223at10) (fit_append (x:=10) (y:=10) actual1223at20 actual1223at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1223at40 actual1223at50) (fit_append (x:=10) (y:=10) actual1223at60 actual1223at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1223at80 actual1223at90) (fit_append (x:=10) (y:=10) actual1223at100 actual1223at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1223at120 actual1223at130) (fit_append (x:=10) (y:=10) actual1223at140 actual1223at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1223at160 actual1223at170) (fit_append (x:=10) (y:=10) actual1223at180 actual1223at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1223at200 actual1223at210) (fit_append (x:=10) (y:=10) actual1223at220 actual1223at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1223at240 actual1223at250) (fit_append (x:=10) (y:=10) actual1223at260 actual1223at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1223at280 actual1223at290) (fit_append (x:=10) (y:=14) actual1223at300 (fit_append (x:=10) (y:=4) actual1223at310 actual1223at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1223
