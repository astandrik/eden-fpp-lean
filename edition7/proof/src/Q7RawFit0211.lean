import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0211

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0211at0 : fitRange 2 1 1 c0211 0 10 = true := by decide +kernel
theorem actual0211at10 : fitRange 2 1 1 c0211 10 10 = true := by decide +kernel
theorem actual0211at20 : fitRange 2 1 1 c0211 20 10 = true := by decide +kernel
theorem actual0211at30 : fitRange 2 1 1 c0211 30 10 = true := by decide +kernel
theorem actual0211at40 : fitRange 2 1 1 c0211 40 10 = true := by decide +kernel
theorem actual0211at50 : fitRange 2 1 1 c0211 50 10 = true := by decide +kernel
theorem actual0211at60 : fitRange 2 1 1 c0211 60 10 = true := by decide +kernel
theorem actual0211at70 : fitRange 2 1 1 c0211 70 10 = true := by decide +kernel
theorem actual0211at80 : fitRange 2 1 1 c0211 80 10 = true := by decide +kernel
theorem actual0211at90 : fitRange 2 1 1 c0211 90 10 = true := by decide +kernel
theorem actual0211at100 : fitRange 2 1 1 c0211 100 10 = true := by decide +kernel
theorem actual0211at110 : fitRange 2 1 1 c0211 110 10 = true := by decide +kernel
theorem actual0211at120 : fitRange 2 1 1 c0211 120 10 = true := by decide +kernel
theorem actual0211at130 : fitRange 2 1 1 c0211 130 10 = true := by decide +kernel
theorem actual0211at140 : fitRange 2 1 1 c0211 140 10 = true := by decide +kernel
theorem actual0211at150 : fitRange 2 1 1 c0211 150 10 = true := by decide +kernel
theorem actual0211at160 : fitRange 2 1 1 c0211 160 10 = true := by decide +kernel
theorem actual0211at170 : fitRange 2 1 1 c0211 170 10 = true := by decide +kernel
theorem actual0211at180 : fitRange 2 1 1 c0211 180 10 = true := by decide +kernel
theorem actual0211at190 : fitRange 2 1 1 c0211 190 10 = true := by decide +kernel
theorem actual0211at200 : fitRange 2 1 1 c0211 200 10 = true := by decide +kernel
theorem actual0211at210 : fitRange 2 1 1 c0211 210 10 = true := by decide +kernel
theorem actual0211at220 : fitRange 2 1 1 c0211 220 10 = true := by decide +kernel
theorem actual0211at230 : fitRange 2 1 1 c0211 230 10 = true := by decide +kernel
theorem actual0211at240 : fitRange 2 1 1 c0211 240 10 = true := by decide +kernel
theorem actual0211at250 : fitRange 2 1 1 c0211 250 10 = true := by decide +kernel
theorem actual0211at260 : fitRange 2 1 1 c0211 260 10 = true := by decide +kernel
theorem actual0211at270 : fitRange 2 1 1 c0211 270 10 = true := by decide +kernel
theorem actual0211at280 : fitRange 2 1 1 c0211 280 4 = true := by decide +kernel

theorem fitted0211 : Fitted 2 1 1 c0211 := by
  have h : central 2 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0211at0 (fit_append (x:=10) (y:=10) actual0211at10 actual0211at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0211at30 actual0211at40) (fit_append (x:=10) (y:=10) actual0211at50 actual0211at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0211at70 (fit_append (x:=10) (y:=10) actual0211at80 actual0211at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0211at100 actual0211at110) (fit_append (x:=10) (y:=10) actual0211at120 actual0211at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0211at140 (fit_append (x:=10) (y:=10) actual0211at150 actual0211at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0211at170 actual0211at180) (fit_append (x:=10) (y:=10) actual0211at190 actual0211at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0211at210 actual0211at220) (fit_append (x:=10) (y:=10) actual0211at230 actual0211at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0211at250 actual0211at260) (fit_append (x:=10) (y:=4) actual0211at270 actual0211at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0211
