import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1220

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1220at0 : fitRange 12 2 0 c1220 0 10 = true := by decide +kernel
theorem actual1220at10 : fitRange 12 2 0 c1220 10 10 = true := by decide +kernel
theorem actual1220at20 : fitRange 12 2 0 c1220 20 10 = true := by decide +kernel
theorem actual1220at30 : fitRange 12 2 0 c1220 30 10 = true := by decide +kernel
theorem actual1220at40 : fitRange 12 2 0 c1220 40 10 = true := by decide +kernel
theorem actual1220at50 : fitRange 12 2 0 c1220 50 10 = true := by decide +kernel
theorem actual1220at60 : fitRange 12 2 0 c1220 60 10 = true := by decide +kernel
theorem actual1220at70 : fitRange 12 2 0 c1220 70 10 = true := by decide +kernel
theorem actual1220at80 : fitRange 12 2 0 c1220 80 10 = true := by decide +kernel
theorem actual1220at90 : fitRange 12 2 0 c1220 90 10 = true := by decide +kernel
theorem actual1220at100 : fitRange 12 2 0 c1220 100 10 = true := by decide +kernel
theorem actual1220at110 : fitRange 12 2 0 c1220 110 10 = true := by decide +kernel
theorem actual1220at120 : fitRange 12 2 0 c1220 120 10 = true := by decide +kernel
theorem actual1220at130 : fitRange 12 2 0 c1220 130 10 = true := by decide +kernel
theorem actual1220at140 : fitRange 12 2 0 c1220 140 10 = true := by decide +kernel
theorem actual1220at150 : fitRange 12 2 0 c1220 150 10 = true := by decide +kernel
theorem actual1220at160 : fitRange 12 2 0 c1220 160 10 = true := by decide +kernel
theorem actual1220at170 : fitRange 12 2 0 c1220 170 10 = true := by decide +kernel
theorem actual1220at180 : fitRange 12 2 0 c1220 180 10 = true := by decide +kernel
theorem actual1220at190 : fitRange 12 2 0 c1220 190 10 = true := by decide +kernel
theorem actual1220at200 : fitRange 12 2 0 c1220 200 10 = true := by decide +kernel
theorem actual1220at210 : fitRange 12 2 0 c1220 210 10 = true := by decide +kernel
theorem actual1220at220 : fitRange 12 2 0 c1220 220 10 = true := by decide +kernel
theorem actual1220at230 : fitRange 12 2 0 c1220 230 10 = true := by decide +kernel
theorem actual1220at240 : fitRange 12 2 0 c1220 240 10 = true := by decide +kernel
theorem actual1220at250 : fitRange 12 2 0 c1220 250 10 = true := by decide +kernel
theorem actual1220at260 : fitRange 12 2 0 c1220 260 10 = true := by decide +kernel
theorem actual1220at270 : fitRange 12 2 0 c1220 270 10 = true := by decide +kernel
theorem actual1220at280 : fitRange 12 2 0 c1220 280 10 = true := by decide +kernel
theorem actual1220at290 : fitRange 12 2 0 c1220 290 10 = true := by decide +kernel
theorem actual1220at300 : fitRange 12 2 0 c1220 300 10 = true := by decide +kernel
theorem actual1220at310 : fitRange 12 2 0 c1220 310 10 = true := by decide +kernel
theorem actual1220at320 : fitRange 12 2 0 c1220 320 4 = true := by decide +kernel

theorem fitted1220 : Fitted 12 2 0 c1220 := by
  have h : central 12 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=164) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1220at0 actual1220at10) (fit_append (x:=10) (y:=10) actual1220at20 actual1220at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1220at40 actual1220at50) (fit_append (x:=10) (y:=10) actual1220at60 actual1220at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1220at80 actual1220at90) (fit_append (x:=10) (y:=10) actual1220at100 actual1220at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1220at120 actual1220at130) (fit_append (x:=10) (y:=10) actual1220at140 actual1220at150)))) (fit_append (x:=80) (y:=84) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1220at160 actual1220at170) (fit_append (x:=10) (y:=10) actual1220at180 actual1220at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1220at200 actual1220at210) (fit_append (x:=10) (y:=10) actual1220at220 actual1220at230))) (fit_append (x:=40) (y:=44) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1220at240 actual1220at250) (fit_append (x:=10) (y:=10) actual1220at260 actual1220at270)) (fit_append (x:=20) (y:=24) (fit_append (x:=10) (y:=10) actual1220at280 actual1220at290) (fit_append (x:=10) (y:=14) actual1220at300 (fit_append (x:=10) (y:=4) actual1220at310 actual1220at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1220
