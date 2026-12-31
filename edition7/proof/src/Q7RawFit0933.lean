import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0933

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0933at0 : fitRange 9 3 3 c0933 0 10 = true := by decide +kernel
theorem actual0933at10 : fitRange 9 3 3 c0933 10 10 = true := by decide +kernel
theorem actual0933at20 : fitRange 9 3 3 c0933 20 10 = true := by decide +kernel
theorem actual0933at30 : fitRange 9 3 3 c0933 30 10 = true := by decide +kernel
theorem actual0933at40 : fitRange 9 3 3 c0933 40 10 = true := by decide +kernel
theorem actual0933at50 : fitRange 9 3 3 c0933 50 10 = true := by decide +kernel
theorem actual0933at60 : fitRange 9 3 3 c0933 60 10 = true := by decide +kernel
theorem actual0933at70 : fitRange 9 3 3 c0933 70 10 = true := by decide +kernel
theorem actual0933at80 : fitRange 9 3 3 c0933 80 10 = true := by decide +kernel
theorem actual0933at90 : fitRange 9 3 3 c0933 90 10 = true := by decide +kernel
theorem actual0933at100 : fitRange 9 3 3 c0933 100 10 = true := by decide +kernel
theorem actual0933at110 : fitRange 9 3 3 c0933 110 10 = true := by decide +kernel
theorem actual0933at120 : fitRange 9 3 3 c0933 120 10 = true := by decide +kernel
theorem actual0933at130 : fitRange 9 3 3 c0933 130 10 = true := by decide +kernel
theorem actual0933at140 : fitRange 9 3 3 c0933 140 10 = true := by decide +kernel
theorem actual0933at150 : fitRange 9 3 3 c0933 150 10 = true := by decide +kernel
theorem actual0933at160 : fitRange 9 3 3 c0933 160 10 = true := by decide +kernel
theorem actual0933at170 : fitRange 9 3 3 c0933 170 10 = true := by decide +kernel
theorem actual0933at180 : fitRange 9 3 3 c0933 180 10 = true := by decide +kernel
theorem actual0933at190 : fitRange 9 3 3 c0933 190 10 = true := by decide +kernel
theorem actual0933at200 : fitRange 9 3 3 c0933 200 10 = true := by decide +kernel
theorem actual0933at210 : fitRange 9 3 3 c0933 210 10 = true := by decide +kernel
theorem actual0933at220 : fitRange 9 3 3 c0933 220 10 = true := by decide +kernel
theorem actual0933at230 : fitRange 9 3 3 c0933 230 10 = true := by decide +kernel
theorem actual0933at240 : fitRange 9 3 3 c0933 240 10 = true := by decide +kernel
theorem actual0933at250 : fitRange 9 3 3 c0933 250 10 = true := by decide +kernel
theorem actual0933at260 : fitRange 9 3 3 c0933 260 10 = true := by decide +kernel
theorem actual0933at270 : fitRange 9 3 3 c0933 270 10 = true := by decide +kernel
theorem actual0933at280 : fitRange 9 3 3 c0933 280 10 = true := by decide +kernel
theorem actual0933at290 : fitRange 9 3 3 c0933 290 10 = true := by decide +kernel
theorem actual0933at300 : fitRange 9 3 3 c0933 300 10 = true := by decide +kernel
theorem actual0933at310 : fitRange 9 3 3 c0933 310 2 = true := by decide +kernel

theorem fitted0933 : Fitted 9 3 3 c0933 := by
  have h : central 9 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0933at0 actual0933at10) (fit_append (x:=10) (y:=10) actual0933at20 actual0933at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0933at40 actual0933at50) (fit_append (x:=10) (y:=10) actual0933at60 actual0933at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0933at80 actual0933at90) (fit_append (x:=10) (y:=10) actual0933at100 actual0933at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0933at120 actual0933at130) (fit_append (x:=10) (y:=10) actual0933at140 actual0933at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0933at160 actual0933at170) (fit_append (x:=10) (y:=10) actual0933at180 actual0933at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0933at200 actual0933at210) (fit_append (x:=10) (y:=10) actual0933at220 actual0933at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0933at240 actual0933at250) (fit_append (x:=10) (y:=10) actual0933at260 actual0933at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0933at280 actual0933at290) (fit_append (x:=10) (y:=2) actual0933at300 actual0933at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0933
