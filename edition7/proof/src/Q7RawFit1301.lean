import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1301

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1301at0 : fitRange 13 0 1 c1301 0 10 = true := by decide +kernel
theorem actual1301at10 : fitRange 13 0 1 c1301 10 10 = true := by decide +kernel
theorem actual1301at20 : fitRange 13 0 1 c1301 20 10 = true := by decide +kernel
theorem actual1301at30 : fitRange 13 0 1 c1301 30 10 = true := by decide +kernel
theorem actual1301at40 : fitRange 13 0 1 c1301 40 10 = true := by decide +kernel
theorem actual1301at50 : fitRange 13 0 1 c1301 50 10 = true := by decide +kernel
theorem actual1301at60 : fitRange 13 0 1 c1301 60 10 = true := by decide +kernel
theorem actual1301at70 : fitRange 13 0 1 c1301 70 10 = true := by decide +kernel
theorem actual1301at80 : fitRange 13 0 1 c1301 80 10 = true := by decide +kernel
theorem actual1301at90 : fitRange 13 0 1 c1301 90 10 = true := by decide +kernel
theorem actual1301at100 : fitRange 13 0 1 c1301 100 10 = true := by decide +kernel
theorem actual1301at110 : fitRange 13 0 1 c1301 110 10 = true := by decide +kernel
theorem actual1301at120 : fitRange 13 0 1 c1301 120 10 = true := by decide +kernel
theorem actual1301at130 : fitRange 13 0 1 c1301 130 10 = true := by decide +kernel
theorem actual1301at140 : fitRange 13 0 1 c1301 140 10 = true := by decide +kernel
theorem actual1301at150 : fitRange 13 0 1 c1301 150 10 = true := by decide +kernel
theorem actual1301at160 : fitRange 13 0 1 c1301 160 10 = true := by decide +kernel
theorem actual1301at170 : fitRange 13 0 1 c1301 170 10 = true := by decide +kernel
theorem actual1301at180 : fitRange 13 0 1 c1301 180 10 = true := by decide +kernel
theorem actual1301at190 : fitRange 13 0 1 c1301 190 10 = true := by decide +kernel
theorem actual1301at200 : fitRange 13 0 1 c1301 200 10 = true := by decide +kernel
theorem actual1301at210 : fitRange 13 0 1 c1301 210 10 = true := by decide +kernel
theorem actual1301at220 : fitRange 13 0 1 c1301 220 10 = true := by decide +kernel
theorem actual1301at230 : fitRange 13 0 1 c1301 230 10 = true := by decide +kernel
theorem actual1301at240 : fitRange 13 0 1 c1301 240 10 = true := by decide +kernel
theorem actual1301at250 : fitRange 13 0 1 c1301 250 10 = true := by decide +kernel
theorem actual1301at260 : fitRange 13 0 1 c1301 260 10 = true := by decide +kernel
theorem actual1301at270 : fitRange 13 0 1 c1301 270 10 = true := by decide +kernel
theorem actual1301at280 : fitRange 13 0 1 c1301 280 10 = true := by decide +kernel
theorem actual1301at290 : fitRange 13 0 1 c1301 290 10 = true := by decide +kernel
theorem actual1301at300 : fitRange 13 0 1 c1301 300 10 = true := by decide +kernel
theorem actual1301at310 : fitRange 13 0 1 c1301 310 10 = true := by decide +kernel
theorem actual1301at320 : fitRange 13 0 1 c1301 320 8 = true := by decide +kernel

theorem fitted1301 : Fitted 13 0 1 c1301 := by
  have h : central 13 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=168) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1301at0 actual1301at10) (fit_append (x:=10) (y:=10) actual1301at20 actual1301at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1301at40 actual1301at50) (fit_append (x:=10) (y:=10) actual1301at60 actual1301at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1301at80 actual1301at90) (fit_append (x:=10) (y:=10) actual1301at100 actual1301at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1301at120 actual1301at130) (fit_append (x:=10) (y:=10) actual1301at140 actual1301at150)))) (fit_append (x:=80) (y:=88) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1301at160 actual1301at170) (fit_append (x:=10) (y:=10) actual1301at180 actual1301at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1301at200 actual1301at210) (fit_append (x:=10) (y:=10) actual1301at220 actual1301at230))) (fit_append (x:=40) (y:=48) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1301at240 actual1301at250) (fit_append (x:=10) (y:=10) actual1301at260 actual1301at270)) (fit_append (x:=20) (y:=28) (fit_append (x:=10) (y:=10) actual1301at280 actual1301at290) (fit_append (x:=10) (y:=18) actual1301at300 (fit_append (x:=10) (y:=8) actual1301at310 actual1301at320)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1301
