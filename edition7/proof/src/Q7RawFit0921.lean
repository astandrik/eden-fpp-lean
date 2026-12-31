import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0921

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0921at0 : fitRange 9 2 1 c0921 0 10 = true := by decide +kernel
theorem actual0921at10 : fitRange 9 2 1 c0921 10 10 = true := by decide +kernel
theorem actual0921at20 : fitRange 9 2 1 c0921 20 10 = true := by decide +kernel
theorem actual0921at30 : fitRange 9 2 1 c0921 30 10 = true := by decide +kernel
theorem actual0921at40 : fitRange 9 2 1 c0921 40 10 = true := by decide +kernel
theorem actual0921at50 : fitRange 9 2 1 c0921 50 10 = true := by decide +kernel
theorem actual0921at60 : fitRange 9 2 1 c0921 60 10 = true := by decide +kernel
theorem actual0921at70 : fitRange 9 2 1 c0921 70 10 = true := by decide +kernel
theorem actual0921at80 : fitRange 9 2 1 c0921 80 10 = true := by decide +kernel
theorem actual0921at90 : fitRange 9 2 1 c0921 90 10 = true := by decide +kernel
theorem actual0921at100 : fitRange 9 2 1 c0921 100 10 = true := by decide +kernel
theorem actual0921at110 : fitRange 9 2 1 c0921 110 10 = true := by decide +kernel
theorem actual0921at120 : fitRange 9 2 1 c0921 120 10 = true := by decide +kernel
theorem actual0921at130 : fitRange 9 2 1 c0921 130 10 = true := by decide +kernel
theorem actual0921at140 : fitRange 9 2 1 c0921 140 10 = true := by decide +kernel
theorem actual0921at150 : fitRange 9 2 1 c0921 150 10 = true := by decide +kernel
theorem actual0921at160 : fitRange 9 2 1 c0921 160 10 = true := by decide +kernel
theorem actual0921at170 : fitRange 9 2 1 c0921 170 10 = true := by decide +kernel
theorem actual0921at180 : fitRange 9 2 1 c0921 180 10 = true := by decide +kernel
theorem actual0921at190 : fitRange 9 2 1 c0921 190 10 = true := by decide +kernel
theorem actual0921at200 : fitRange 9 2 1 c0921 200 10 = true := by decide +kernel
theorem actual0921at210 : fitRange 9 2 1 c0921 210 10 = true := by decide +kernel
theorem actual0921at220 : fitRange 9 2 1 c0921 220 10 = true := by decide +kernel
theorem actual0921at230 : fitRange 9 2 1 c0921 230 10 = true := by decide +kernel
theorem actual0921at240 : fitRange 9 2 1 c0921 240 10 = true := by decide +kernel
theorem actual0921at250 : fitRange 9 2 1 c0921 250 10 = true := by decide +kernel
theorem actual0921at260 : fitRange 9 2 1 c0921 260 10 = true := by decide +kernel
theorem actual0921at270 : fitRange 9 2 1 c0921 270 10 = true := by decide +kernel
theorem actual0921at280 : fitRange 9 2 1 c0921 280 10 = true := by decide +kernel
theorem actual0921at290 : fitRange 9 2 1 c0921 290 10 = true := by decide +kernel
theorem actual0921at300 : fitRange 9 2 1 c0921 300 10 = true := by decide +kernel
theorem actual0921at310 : fitRange 9 2 1 c0921 310 2 = true := by decide +kernel

theorem fitted0921 : Fitted 9 2 1 c0921 := by
  have h : central 9 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0921at0 actual0921at10) (fit_append (x:=10) (y:=10) actual0921at20 actual0921at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0921at40 actual0921at50) (fit_append (x:=10) (y:=10) actual0921at60 actual0921at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0921at80 actual0921at90) (fit_append (x:=10) (y:=10) actual0921at100 actual0921at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0921at120 actual0921at130) (fit_append (x:=10) (y:=10) actual0921at140 actual0921at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0921at160 actual0921at170) (fit_append (x:=10) (y:=10) actual0921at180 actual0921at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0921at200 actual0921at210) (fit_append (x:=10) (y:=10) actual0921at220 actual0921at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0921at240 actual0921at250) (fit_append (x:=10) (y:=10) actual0921at260 actual0921at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0921at280 actual0921at290) (fit_append (x:=10) (y:=2) actual0921at300 actual0921at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0921
