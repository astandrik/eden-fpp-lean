import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0900

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0900at0 : fitRange 9 0 0 c0900 0 10 = true := by decide +kernel
theorem actual0900at10 : fitRange 9 0 0 c0900 10 10 = true := by decide +kernel
theorem actual0900at20 : fitRange 9 0 0 c0900 20 10 = true := by decide +kernel
theorem actual0900at30 : fitRange 9 0 0 c0900 30 10 = true := by decide +kernel
theorem actual0900at40 : fitRange 9 0 0 c0900 40 10 = true := by decide +kernel
theorem actual0900at50 : fitRange 9 0 0 c0900 50 10 = true := by decide +kernel
theorem actual0900at60 : fitRange 9 0 0 c0900 60 10 = true := by decide +kernel
theorem actual0900at70 : fitRange 9 0 0 c0900 70 10 = true := by decide +kernel
theorem actual0900at80 : fitRange 9 0 0 c0900 80 10 = true := by decide +kernel
theorem actual0900at90 : fitRange 9 0 0 c0900 90 10 = true := by decide +kernel
theorem actual0900at100 : fitRange 9 0 0 c0900 100 10 = true := by decide +kernel
theorem actual0900at110 : fitRange 9 0 0 c0900 110 10 = true := by decide +kernel
theorem actual0900at120 : fitRange 9 0 0 c0900 120 10 = true := by decide +kernel
theorem actual0900at130 : fitRange 9 0 0 c0900 130 10 = true := by decide +kernel
theorem actual0900at140 : fitRange 9 0 0 c0900 140 10 = true := by decide +kernel
theorem actual0900at150 : fitRange 9 0 0 c0900 150 10 = true := by decide +kernel
theorem actual0900at160 : fitRange 9 0 0 c0900 160 10 = true := by decide +kernel
theorem actual0900at170 : fitRange 9 0 0 c0900 170 10 = true := by decide +kernel
theorem actual0900at180 : fitRange 9 0 0 c0900 180 10 = true := by decide +kernel
theorem actual0900at190 : fitRange 9 0 0 c0900 190 10 = true := by decide +kernel
theorem actual0900at200 : fitRange 9 0 0 c0900 200 10 = true := by decide +kernel
theorem actual0900at210 : fitRange 9 0 0 c0900 210 10 = true := by decide +kernel
theorem actual0900at220 : fitRange 9 0 0 c0900 220 10 = true := by decide +kernel
theorem actual0900at230 : fitRange 9 0 0 c0900 230 10 = true := by decide +kernel
theorem actual0900at240 : fitRange 9 0 0 c0900 240 10 = true := by decide +kernel
theorem actual0900at250 : fitRange 9 0 0 c0900 250 10 = true := by decide +kernel
theorem actual0900at260 : fitRange 9 0 0 c0900 260 10 = true := by decide +kernel
theorem actual0900at270 : fitRange 9 0 0 c0900 270 10 = true := by decide +kernel
theorem actual0900at280 : fitRange 9 0 0 c0900 280 10 = true := by decide +kernel
theorem actual0900at290 : fitRange 9 0 0 c0900 290 10 = true := by decide +kernel
theorem actual0900at300 : fitRange 9 0 0 c0900 300 10 = true := by decide +kernel
theorem actual0900at310 : fitRange 9 0 0 c0900 310 2 = true := by decide +kernel

theorem fitted0900 : Fitted 9 0 0 c0900 := by
  have h : central 9 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0900at0 actual0900at10) (fit_append (x:=10) (y:=10) actual0900at20 actual0900at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0900at40 actual0900at50) (fit_append (x:=10) (y:=10) actual0900at60 actual0900at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0900at80 actual0900at90) (fit_append (x:=10) (y:=10) actual0900at100 actual0900at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0900at120 actual0900at130) (fit_append (x:=10) (y:=10) actual0900at140 actual0900at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0900at160 actual0900at170) (fit_append (x:=10) (y:=10) actual0900at180 actual0900at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0900at200 actual0900at210) (fit_append (x:=10) (y:=10) actual0900at220 actual0900at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0900at240 actual0900at250) (fit_append (x:=10) (y:=10) actual0900at260 actual0900at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0900at280 actual0900at290) (fit_append (x:=10) (y:=2) actual0900at300 actual0900at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0900
