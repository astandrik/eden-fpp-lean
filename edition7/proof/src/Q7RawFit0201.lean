import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0201

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0201at0 : fitRange 2 0 1 c0201 0 10 = true := by decide +kernel
theorem actual0201at10 : fitRange 2 0 1 c0201 10 10 = true := by decide +kernel
theorem actual0201at20 : fitRange 2 0 1 c0201 20 10 = true := by decide +kernel
theorem actual0201at30 : fitRange 2 0 1 c0201 30 10 = true := by decide +kernel
theorem actual0201at40 : fitRange 2 0 1 c0201 40 10 = true := by decide +kernel
theorem actual0201at50 : fitRange 2 0 1 c0201 50 10 = true := by decide +kernel
theorem actual0201at60 : fitRange 2 0 1 c0201 60 10 = true := by decide +kernel
theorem actual0201at70 : fitRange 2 0 1 c0201 70 10 = true := by decide +kernel
theorem actual0201at80 : fitRange 2 0 1 c0201 80 10 = true := by decide +kernel
theorem actual0201at90 : fitRange 2 0 1 c0201 90 10 = true := by decide +kernel
theorem actual0201at100 : fitRange 2 0 1 c0201 100 10 = true := by decide +kernel
theorem actual0201at110 : fitRange 2 0 1 c0201 110 10 = true := by decide +kernel
theorem actual0201at120 : fitRange 2 0 1 c0201 120 10 = true := by decide +kernel
theorem actual0201at130 : fitRange 2 0 1 c0201 130 10 = true := by decide +kernel
theorem actual0201at140 : fitRange 2 0 1 c0201 140 10 = true := by decide +kernel
theorem actual0201at150 : fitRange 2 0 1 c0201 150 10 = true := by decide +kernel
theorem actual0201at160 : fitRange 2 0 1 c0201 160 10 = true := by decide +kernel
theorem actual0201at170 : fitRange 2 0 1 c0201 170 10 = true := by decide +kernel
theorem actual0201at180 : fitRange 2 0 1 c0201 180 10 = true := by decide +kernel
theorem actual0201at190 : fitRange 2 0 1 c0201 190 10 = true := by decide +kernel
theorem actual0201at200 : fitRange 2 0 1 c0201 200 10 = true := by decide +kernel
theorem actual0201at210 : fitRange 2 0 1 c0201 210 10 = true := by decide +kernel
theorem actual0201at220 : fitRange 2 0 1 c0201 220 10 = true := by decide +kernel
theorem actual0201at230 : fitRange 2 0 1 c0201 230 10 = true := by decide +kernel
theorem actual0201at240 : fitRange 2 0 1 c0201 240 10 = true := by decide +kernel
theorem actual0201at250 : fitRange 2 0 1 c0201 250 10 = true := by decide +kernel
theorem actual0201at260 : fitRange 2 0 1 c0201 260 10 = true := by decide +kernel
theorem actual0201at270 : fitRange 2 0 1 c0201 270 10 = true := by decide +kernel
theorem actual0201at280 : fitRange 2 0 1 c0201 280 4 = true := by decide +kernel

theorem fitted0201 : Fitted 2 0 1 c0201 := by
  have h : central 2 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0201at0 (fit_append (x:=10) (y:=10) actual0201at10 actual0201at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0201at30 actual0201at40) (fit_append (x:=10) (y:=10) actual0201at50 actual0201at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0201at70 (fit_append (x:=10) (y:=10) actual0201at80 actual0201at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0201at100 actual0201at110) (fit_append (x:=10) (y:=10) actual0201at120 actual0201at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0201at140 (fit_append (x:=10) (y:=10) actual0201at150 actual0201at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0201at170 actual0201at180) (fit_append (x:=10) (y:=10) actual0201at190 actual0201at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0201at210 actual0201at220) (fit_append (x:=10) (y:=10) actual0201at230 actual0201at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0201at250 actual0201at260) (fit_append (x:=10) (y:=4) actual0201at270 actual0201at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0201
