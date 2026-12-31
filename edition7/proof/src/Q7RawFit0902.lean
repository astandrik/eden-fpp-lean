import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0902

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0902at0 : fitRange 9 0 2 c0902 0 10 = true := by decide +kernel
theorem actual0902at10 : fitRange 9 0 2 c0902 10 10 = true := by decide +kernel
theorem actual0902at20 : fitRange 9 0 2 c0902 20 10 = true := by decide +kernel
theorem actual0902at30 : fitRange 9 0 2 c0902 30 10 = true := by decide +kernel
theorem actual0902at40 : fitRange 9 0 2 c0902 40 10 = true := by decide +kernel
theorem actual0902at50 : fitRange 9 0 2 c0902 50 10 = true := by decide +kernel
theorem actual0902at60 : fitRange 9 0 2 c0902 60 10 = true := by decide +kernel
theorem actual0902at70 : fitRange 9 0 2 c0902 70 10 = true := by decide +kernel
theorem actual0902at80 : fitRange 9 0 2 c0902 80 10 = true := by decide +kernel
theorem actual0902at90 : fitRange 9 0 2 c0902 90 10 = true := by decide +kernel
theorem actual0902at100 : fitRange 9 0 2 c0902 100 10 = true := by decide +kernel
theorem actual0902at110 : fitRange 9 0 2 c0902 110 10 = true := by decide +kernel
theorem actual0902at120 : fitRange 9 0 2 c0902 120 10 = true := by decide +kernel
theorem actual0902at130 : fitRange 9 0 2 c0902 130 10 = true := by decide +kernel
theorem actual0902at140 : fitRange 9 0 2 c0902 140 10 = true := by decide +kernel
theorem actual0902at150 : fitRange 9 0 2 c0902 150 10 = true := by decide +kernel
theorem actual0902at160 : fitRange 9 0 2 c0902 160 10 = true := by decide +kernel
theorem actual0902at170 : fitRange 9 0 2 c0902 170 10 = true := by decide +kernel
theorem actual0902at180 : fitRange 9 0 2 c0902 180 10 = true := by decide +kernel
theorem actual0902at190 : fitRange 9 0 2 c0902 190 10 = true := by decide +kernel
theorem actual0902at200 : fitRange 9 0 2 c0902 200 10 = true := by decide +kernel
theorem actual0902at210 : fitRange 9 0 2 c0902 210 10 = true := by decide +kernel
theorem actual0902at220 : fitRange 9 0 2 c0902 220 10 = true := by decide +kernel
theorem actual0902at230 : fitRange 9 0 2 c0902 230 10 = true := by decide +kernel
theorem actual0902at240 : fitRange 9 0 2 c0902 240 10 = true := by decide +kernel
theorem actual0902at250 : fitRange 9 0 2 c0902 250 10 = true := by decide +kernel
theorem actual0902at260 : fitRange 9 0 2 c0902 260 10 = true := by decide +kernel
theorem actual0902at270 : fitRange 9 0 2 c0902 270 10 = true := by decide +kernel
theorem actual0902at280 : fitRange 9 0 2 c0902 280 10 = true := by decide +kernel
theorem actual0902at290 : fitRange 9 0 2 c0902 290 10 = true := by decide +kernel
theorem actual0902at300 : fitRange 9 0 2 c0902 300 10 = true := by decide +kernel
theorem actual0902at310 : fitRange 9 0 2 c0902 310 2 = true := by decide +kernel

theorem fitted0902 : Fitted 9 0 2 c0902 := by
  have h : central 9 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=160) (y:=152) (fit_append (x:=80) (y:=80) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0902at0 actual0902at10) (fit_append (x:=10) (y:=10) actual0902at20 actual0902at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0902at40 actual0902at50) (fit_append (x:=10) (y:=10) actual0902at60 actual0902at70))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0902at80 actual0902at90) (fit_append (x:=10) (y:=10) actual0902at100 actual0902at110)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0902at120 actual0902at130) (fit_append (x:=10) (y:=10) actual0902at140 actual0902at150)))) (fit_append (x:=80) (y:=72) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0902at160 actual0902at170) (fit_append (x:=10) (y:=10) actual0902at180 actual0902at190)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0902at200 actual0902at210) (fit_append (x:=10) (y:=10) actual0902at220 actual0902at230))) (fit_append (x:=40) (y:=32) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0902at240 actual0902at250) (fit_append (x:=10) (y:=10) actual0902at260 actual0902at270)) (fit_append (x:=20) (y:=12) (fit_append (x:=10) (y:=10) actual0902at280 actual0902at290) (fit_append (x:=10) (y:=2) actual0902at300 actual0902at310))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0902
