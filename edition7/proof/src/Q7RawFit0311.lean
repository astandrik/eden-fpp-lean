import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0311

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0311at0 : fitRange 3 1 1 c0311 0 10 = true := by decide +kernel
theorem actual0311at10 : fitRange 3 1 1 c0311 10 10 = true := by decide +kernel
theorem actual0311at20 : fitRange 3 1 1 c0311 20 10 = true := by decide +kernel
theorem actual0311at30 : fitRange 3 1 1 c0311 30 10 = true := by decide +kernel
theorem actual0311at40 : fitRange 3 1 1 c0311 40 10 = true := by decide +kernel
theorem actual0311at50 : fitRange 3 1 1 c0311 50 10 = true := by decide +kernel
theorem actual0311at60 : fitRange 3 1 1 c0311 60 10 = true := by decide +kernel
theorem actual0311at70 : fitRange 3 1 1 c0311 70 10 = true := by decide +kernel
theorem actual0311at80 : fitRange 3 1 1 c0311 80 10 = true := by decide +kernel
theorem actual0311at90 : fitRange 3 1 1 c0311 90 10 = true := by decide +kernel
theorem actual0311at100 : fitRange 3 1 1 c0311 100 10 = true := by decide +kernel
theorem actual0311at110 : fitRange 3 1 1 c0311 110 10 = true := by decide +kernel
theorem actual0311at120 : fitRange 3 1 1 c0311 120 10 = true := by decide +kernel
theorem actual0311at130 : fitRange 3 1 1 c0311 130 10 = true := by decide +kernel
theorem actual0311at140 : fitRange 3 1 1 c0311 140 10 = true := by decide +kernel
theorem actual0311at150 : fitRange 3 1 1 c0311 150 10 = true := by decide +kernel
theorem actual0311at160 : fitRange 3 1 1 c0311 160 10 = true := by decide +kernel
theorem actual0311at170 : fitRange 3 1 1 c0311 170 10 = true := by decide +kernel
theorem actual0311at180 : fitRange 3 1 1 c0311 180 10 = true := by decide +kernel
theorem actual0311at190 : fitRange 3 1 1 c0311 190 10 = true := by decide +kernel
theorem actual0311at200 : fitRange 3 1 1 c0311 200 10 = true := by decide +kernel
theorem actual0311at210 : fitRange 3 1 1 c0311 210 10 = true := by decide +kernel
theorem actual0311at220 : fitRange 3 1 1 c0311 220 10 = true := by decide +kernel
theorem actual0311at230 : fitRange 3 1 1 c0311 230 10 = true := by decide +kernel
theorem actual0311at240 : fitRange 3 1 1 c0311 240 10 = true := by decide +kernel
theorem actual0311at250 : fitRange 3 1 1 c0311 250 10 = true := by decide +kernel
theorem actual0311at260 : fitRange 3 1 1 c0311 260 10 = true := by decide +kernel
theorem actual0311at270 : fitRange 3 1 1 c0311 270 10 = true := by decide +kernel
theorem actual0311at280 : fitRange 3 1 1 c0311 280 8 = true := by decide +kernel

theorem fitted0311 : Fitted 3 1 1 c0311 := by
  have h : central 3 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0311at0 (fit_append (x:=10) (y:=10) actual0311at10 actual0311at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0311at30 actual0311at40) (fit_append (x:=10) (y:=10) actual0311at50 actual0311at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0311at70 (fit_append (x:=10) (y:=10) actual0311at80 actual0311at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0311at100 actual0311at110) (fit_append (x:=10) (y:=10) actual0311at120 actual0311at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0311at140 (fit_append (x:=10) (y:=10) actual0311at150 actual0311at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0311at170 actual0311at180) (fit_append (x:=10) (y:=10) actual0311at190 actual0311at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0311at210 actual0311at220) (fit_append (x:=10) (y:=10) actual0311at230 actual0311at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0311at250 actual0311at260) (fit_append (x:=10) (y:=8) actual0311at270 actual0311at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0311
