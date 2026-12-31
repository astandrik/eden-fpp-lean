import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0200

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0200at0 : fitRange 2 0 0 c0200 0 10 = true := by decide +kernel
theorem actual0200at10 : fitRange 2 0 0 c0200 10 10 = true := by decide +kernel
theorem actual0200at20 : fitRange 2 0 0 c0200 20 10 = true := by decide +kernel
theorem actual0200at30 : fitRange 2 0 0 c0200 30 10 = true := by decide +kernel
theorem actual0200at40 : fitRange 2 0 0 c0200 40 10 = true := by decide +kernel
theorem actual0200at50 : fitRange 2 0 0 c0200 50 10 = true := by decide +kernel
theorem actual0200at60 : fitRange 2 0 0 c0200 60 10 = true := by decide +kernel
theorem actual0200at70 : fitRange 2 0 0 c0200 70 10 = true := by decide +kernel
theorem actual0200at80 : fitRange 2 0 0 c0200 80 10 = true := by decide +kernel
theorem actual0200at90 : fitRange 2 0 0 c0200 90 10 = true := by decide +kernel
theorem actual0200at100 : fitRange 2 0 0 c0200 100 10 = true := by decide +kernel
theorem actual0200at110 : fitRange 2 0 0 c0200 110 10 = true := by decide +kernel
theorem actual0200at120 : fitRange 2 0 0 c0200 120 10 = true := by decide +kernel
theorem actual0200at130 : fitRange 2 0 0 c0200 130 10 = true := by decide +kernel
theorem actual0200at140 : fitRange 2 0 0 c0200 140 10 = true := by decide +kernel
theorem actual0200at150 : fitRange 2 0 0 c0200 150 10 = true := by decide +kernel
theorem actual0200at160 : fitRange 2 0 0 c0200 160 10 = true := by decide +kernel
theorem actual0200at170 : fitRange 2 0 0 c0200 170 10 = true := by decide +kernel
theorem actual0200at180 : fitRange 2 0 0 c0200 180 10 = true := by decide +kernel
theorem actual0200at190 : fitRange 2 0 0 c0200 190 10 = true := by decide +kernel
theorem actual0200at200 : fitRange 2 0 0 c0200 200 10 = true := by decide +kernel
theorem actual0200at210 : fitRange 2 0 0 c0200 210 10 = true := by decide +kernel
theorem actual0200at220 : fitRange 2 0 0 c0200 220 10 = true := by decide +kernel
theorem actual0200at230 : fitRange 2 0 0 c0200 230 10 = true := by decide +kernel
theorem actual0200at240 : fitRange 2 0 0 c0200 240 10 = true := by decide +kernel
theorem actual0200at250 : fitRange 2 0 0 c0200 250 10 = true := by decide +kernel
theorem actual0200at260 : fitRange 2 0 0 c0200 260 10 = true := by decide +kernel
theorem actual0200at270 : fitRange 2 0 0 c0200 270 10 = true := by decide +kernel
theorem actual0200at280 : fitRange 2 0 0 c0200 280 4 = true := by decide +kernel

theorem fitted0200 : Fitted 2 0 0 c0200 := by
  have h : central 2 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0200at0 (fit_append (x:=10) (y:=10) actual0200at10 actual0200at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0200at30 actual0200at40) (fit_append (x:=10) (y:=10) actual0200at50 actual0200at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0200at70 (fit_append (x:=10) (y:=10) actual0200at80 actual0200at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0200at100 actual0200at110) (fit_append (x:=10) (y:=10) actual0200at120 actual0200at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0200at140 (fit_append (x:=10) (y:=10) actual0200at150 actual0200at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0200at170 actual0200at180) (fit_append (x:=10) (y:=10) actual0200at190 actual0200at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0200at210 actual0200at220) (fit_append (x:=10) (y:=10) actual0200at230 actual0200at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0200at250 actual0200at260) (fit_append (x:=10) (y:=4) actual0200at270 actual0200at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0200
