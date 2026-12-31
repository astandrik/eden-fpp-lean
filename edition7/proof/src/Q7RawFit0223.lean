import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0223

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0223at0 : fitRange 2 2 3 c0223 0 10 = true := by decide +kernel
theorem actual0223at10 : fitRange 2 2 3 c0223 10 10 = true := by decide +kernel
theorem actual0223at20 : fitRange 2 2 3 c0223 20 10 = true := by decide +kernel
theorem actual0223at30 : fitRange 2 2 3 c0223 30 10 = true := by decide +kernel
theorem actual0223at40 : fitRange 2 2 3 c0223 40 10 = true := by decide +kernel
theorem actual0223at50 : fitRange 2 2 3 c0223 50 10 = true := by decide +kernel
theorem actual0223at60 : fitRange 2 2 3 c0223 60 10 = true := by decide +kernel
theorem actual0223at70 : fitRange 2 2 3 c0223 70 10 = true := by decide +kernel
theorem actual0223at80 : fitRange 2 2 3 c0223 80 10 = true := by decide +kernel
theorem actual0223at90 : fitRange 2 2 3 c0223 90 10 = true := by decide +kernel
theorem actual0223at100 : fitRange 2 2 3 c0223 100 10 = true := by decide +kernel
theorem actual0223at110 : fitRange 2 2 3 c0223 110 10 = true := by decide +kernel
theorem actual0223at120 : fitRange 2 2 3 c0223 120 10 = true := by decide +kernel
theorem actual0223at130 : fitRange 2 2 3 c0223 130 10 = true := by decide +kernel
theorem actual0223at140 : fitRange 2 2 3 c0223 140 10 = true := by decide +kernel
theorem actual0223at150 : fitRange 2 2 3 c0223 150 10 = true := by decide +kernel
theorem actual0223at160 : fitRange 2 2 3 c0223 160 10 = true := by decide +kernel
theorem actual0223at170 : fitRange 2 2 3 c0223 170 10 = true := by decide +kernel
theorem actual0223at180 : fitRange 2 2 3 c0223 180 10 = true := by decide +kernel
theorem actual0223at190 : fitRange 2 2 3 c0223 190 10 = true := by decide +kernel
theorem actual0223at200 : fitRange 2 2 3 c0223 200 10 = true := by decide +kernel
theorem actual0223at210 : fitRange 2 2 3 c0223 210 10 = true := by decide +kernel
theorem actual0223at220 : fitRange 2 2 3 c0223 220 10 = true := by decide +kernel
theorem actual0223at230 : fitRange 2 2 3 c0223 230 10 = true := by decide +kernel
theorem actual0223at240 : fitRange 2 2 3 c0223 240 10 = true := by decide +kernel
theorem actual0223at250 : fitRange 2 2 3 c0223 250 10 = true := by decide +kernel
theorem actual0223at260 : fitRange 2 2 3 c0223 260 10 = true := by decide +kernel
theorem actual0223at270 : fitRange 2 2 3 c0223 270 10 = true := by decide +kernel
theorem actual0223at280 : fitRange 2 2 3 c0223 280 4 = true := by decide +kernel

theorem fitted0223 : Fitted 2 2 3 c0223 := by
  have h : central 2 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0223at0 (fit_append (x:=10) (y:=10) actual0223at10 actual0223at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0223at30 actual0223at40) (fit_append (x:=10) (y:=10) actual0223at50 actual0223at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0223at70 (fit_append (x:=10) (y:=10) actual0223at80 actual0223at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0223at100 actual0223at110) (fit_append (x:=10) (y:=10) actual0223at120 actual0223at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0223at140 (fit_append (x:=10) (y:=10) actual0223at150 actual0223at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0223at170 actual0223at180) (fit_append (x:=10) (y:=10) actual0223at190 actual0223at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0223at210 actual0223at220) (fit_append (x:=10) (y:=10) actual0223at230 actual0223at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0223at250 actual0223at260) (fit_append (x:=10) (y:=4) actual0223at270 actual0223at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0223
