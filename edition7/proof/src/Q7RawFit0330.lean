import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0330

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0330at0 : fitRange 3 3 0 c0330 0 10 = true := by decide +kernel
theorem actual0330at10 : fitRange 3 3 0 c0330 10 10 = true := by decide +kernel
theorem actual0330at20 : fitRange 3 3 0 c0330 20 10 = true := by decide +kernel
theorem actual0330at30 : fitRange 3 3 0 c0330 30 10 = true := by decide +kernel
theorem actual0330at40 : fitRange 3 3 0 c0330 40 10 = true := by decide +kernel
theorem actual0330at50 : fitRange 3 3 0 c0330 50 10 = true := by decide +kernel
theorem actual0330at60 : fitRange 3 3 0 c0330 60 10 = true := by decide +kernel
theorem actual0330at70 : fitRange 3 3 0 c0330 70 10 = true := by decide +kernel
theorem actual0330at80 : fitRange 3 3 0 c0330 80 10 = true := by decide +kernel
theorem actual0330at90 : fitRange 3 3 0 c0330 90 10 = true := by decide +kernel
theorem actual0330at100 : fitRange 3 3 0 c0330 100 10 = true := by decide +kernel
theorem actual0330at110 : fitRange 3 3 0 c0330 110 10 = true := by decide +kernel
theorem actual0330at120 : fitRange 3 3 0 c0330 120 10 = true := by decide +kernel
theorem actual0330at130 : fitRange 3 3 0 c0330 130 10 = true := by decide +kernel
theorem actual0330at140 : fitRange 3 3 0 c0330 140 10 = true := by decide +kernel
theorem actual0330at150 : fitRange 3 3 0 c0330 150 10 = true := by decide +kernel
theorem actual0330at160 : fitRange 3 3 0 c0330 160 10 = true := by decide +kernel
theorem actual0330at170 : fitRange 3 3 0 c0330 170 10 = true := by decide +kernel
theorem actual0330at180 : fitRange 3 3 0 c0330 180 10 = true := by decide +kernel
theorem actual0330at190 : fitRange 3 3 0 c0330 190 10 = true := by decide +kernel
theorem actual0330at200 : fitRange 3 3 0 c0330 200 10 = true := by decide +kernel
theorem actual0330at210 : fitRange 3 3 0 c0330 210 10 = true := by decide +kernel
theorem actual0330at220 : fitRange 3 3 0 c0330 220 10 = true := by decide +kernel
theorem actual0330at230 : fitRange 3 3 0 c0330 230 10 = true := by decide +kernel
theorem actual0330at240 : fitRange 3 3 0 c0330 240 10 = true := by decide +kernel
theorem actual0330at250 : fitRange 3 3 0 c0330 250 10 = true := by decide +kernel
theorem actual0330at260 : fitRange 3 3 0 c0330 260 10 = true := by decide +kernel
theorem actual0330at270 : fitRange 3 3 0 c0330 270 10 = true := by decide +kernel
theorem actual0330at280 : fitRange 3 3 0 c0330 280 8 = true := by decide +kernel

theorem fitted0330 : Fitted 3 3 0 c0330 := by
  have h : central 3 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0330at0 (fit_append (x:=10) (y:=10) actual0330at10 actual0330at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0330at30 actual0330at40) (fit_append (x:=10) (y:=10) actual0330at50 actual0330at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0330at70 (fit_append (x:=10) (y:=10) actual0330at80 actual0330at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0330at100 actual0330at110) (fit_append (x:=10) (y:=10) actual0330at120 actual0330at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0330at140 (fit_append (x:=10) (y:=10) actual0330at150 actual0330at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0330at170 actual0330at180) (fit_append (x:=10) (y:=10) actual0330at190 actual0330at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0330at210 actual0330at220) (fit_append (x:=10) (y:=10) actual0330at230 actual0330at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0330at250 actual0330at260) (fit_append (x:=10) (y:=8) actual0330at270 actual0330at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0330
