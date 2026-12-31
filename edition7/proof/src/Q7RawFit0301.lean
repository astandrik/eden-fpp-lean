import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0301

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0301at0 : fitRange 3 0 1 c0301 0 10 = true := by decide +kernel
theorem actual0301at10 : fitRange 3 0 1 c0301 10 10 = true := by decide +kernel
theorem actual0301at20 : fitRange 3 0 1 c0301 20 10 = true := by decide +kernel
theorem actual0301at30 : fitRange 3 0 1 c0301 30 10 = true := by decide +kernel
theorem actual0301at40 : fitRange 3 0 1 c0301 40 10 = true := by decide +kernel
theorem actual0301at50 : fitRange 3 0 1 c0301 50 10 = true := by decide +kernel
theorem actual0301at60 : fitRange 3 0 1 c0301 60 10 = true := by decide +kernel
theorem actual0301at70 : fitRange 3 0 1 c0301 70 10 = true := by decide +kernel
theorem actual0301at80 : fitRange 3 0 1 c0301 80 10 = true := by decide +kernel
theorem actual0301at90 : fitRange 3 0 1 c0301 90 10 = true := by decide +kernel
theorem actual0301at100 : fitRange 3 0 1 c0301 100 10 = true := by decide +kernel
theorem actual0301at110 : fitRange 3 0 1 c0301 110 10 = true := by decide +kernel
theorem actual0301at120 : fitRange 3 0 1 c0301 120 10 = true := by decide +kernel
theorem actual0301at130 : fitRange 3 0 1 c0301 130 10 = true := by decide +kernel
theorem actual0301at140 : fitRange 3 0 1 c0301 140 10 = true := by decide +kernel
theorem actual0301at150 : fitRange 3 0 1 c0301 150 10 = true := by decide +kernel
theorem actual0301at160 : fitRange 3 0 1 c0301 160 10 = true := by decide +kernel
theorem actual0301at170 : fitRange 3 0 1 c0301 170 10 = true := by decide +kernel
theorem actual0301at180 : fitRange 3 0 1 c0301 180 10 = true := by decide +kernel
theorem actual0301at190 : fitRange 3 0 1 c0301 190 10 = true := by decide +kernel
theorem actual0301at200 : fitRange 3 0 1 c0301 200 10 = true := by decide +kernel
theorem actual0301at210 : fitRange 3 0 1 c0301 210 10 = true := by decide +kernel
theorem actual0301at220 : fitRange 3 0 1 c0301 220 10 = true := by decide +kernel
theorem actual0301at230 : fitRange 3 0 1 c0301 230 10 = true := by decide +kernel
theorem actual0301at240 : fitRange 3 0 1 c0301 240 10 = true := by decide +kernel
theorem actual0301at250 : fitRange 3 0 1 c0301 250 10 = true := by decide +kernel
theorem actual0301at260 : fitRange 3 0 1 c0301 260 10 = true := by decide +kernel
theorem actual0301at270 : fitRange 3 0 1 c0301 270 10 = true := by decide +kernel
theorem actual0301at280 : fitRange 3 0 1 c0301 280 8 = true := by decide +kernel

theorem fitted0301 : Fitted 3 0 1 c0301 := by
  have h : central 3 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0301at0 (fit_append (x:=10) (y:=10) actual0301at10 actual0301at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0301at30 actual0301at40) (fit_append (x:=10) (y:=10) actual0301at50 actual0301at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0301at70 (fit_append (x:=10) (y:=10) actual0301at80 actual0301at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0301at100 actual0301at110) (fit_append (x:=10) (y:=10) actual0301at120 actual0301at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0301at140 (fit_append (x:=10) (y:=10) actual0301at150 actual0301at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0301at170 actual0301at180) (fit_append (x:=10) (y:=10) actual0301at190 actual0301at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0301at210 actual0301at220) (fit_append (x:=10) (y:=10) actual0301at230 actual0301at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0301at250 actual0301at260) (fit_append (x:=10) (y:=8) actual0301at270 actual0301at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0301
