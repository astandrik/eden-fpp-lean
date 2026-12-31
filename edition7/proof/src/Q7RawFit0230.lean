import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0230

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0230at0 : fitRange 2 3 0 c0230 0 10 = true := by decide +kernel
theorem actual0230at10 : fitRange 2 3 0 c0230 10 10 = true := by decide +kernel
theorem actual0230at20 : fitRange 2 3 0 c0230 20 10 = true := by decide +kernel
theorem actual0230at30 : fitRange 2 3 0 c0230 30 10 = true := by decide +kernel
theorem actual0230at40 : fitRange 2 3 0 c0230 40 10 = true := by decide +kernel
theorem actual0230at50 : fitRange 2 3 0 c0230 50 10 = true := by decide +kernel
theorem actual0230at60 : fitRange 2 3 0 c0230 60 10 = true := by decide +kernel
theorem actual0230at70 : fitRange 2 3 0 c0230 70 10 = true := by decide +kernel
theorem actual0230at80 : fitRange 2 3 0 c0230 80 10 = true := by decide +kernel
theorem actual0230at90 : fitRange 2 3 0 c0230 90 10 = true := by decide +kernel
theorem actual0230at100 : fitRange 2 3 0 c0230 100 10 = true := by decide +kernel
theorem actual0230at110 : fitRange 2 3 0 c0230 110 10 = true := by decide +kernel
theorem actual0230at120 : fitRange 2 3 0 c0230 120 10 = true := by decide +kernel
theorem actual0230at130 : fitRange 2 3 0 c0230 130 10 = true := by decide +kernel
theorem actual0230at140 : fitRange 2 3 0 c0230 140 10 = true := by decide +kernel
theorem actual0230at150 : fitRange 2 3 0 c0230 150 10 = true := by decide +kernel
theorem actual0230at160 : fitRange 2 3 0 c0230 160 10 = true := by decide +kernel
theorem actual0230at170 : fitRange 2 3 0 c0230 170 10 = true := by decide +kernel
theorem actual0230at180 : fitRange 2 3 0 c0230 180 10 = true := by decide +kernel
theorem actual0230at190 : fitRange 2 3 0 c0230 190 10 = true := by decide +kernel
theorem actual0230at200 : fitRange 2 3 0 c0230 200 10 = true := by decide +kernel
theorem actual0230at210 : fitRange 2 3 0 c0230 210 10 = true := by decide +kernel
theorem actual0230at220 : fitRange 2 3 0 c0230 220 10 = true := by decide +kernel
theorem actual0230at230 : fitRange 2 3 0 c0230 230 10 = true := by decide +kernel
theorem actual0230at240 : fitRange 2 3 0 c0230 240 10 = true := by decide +kernel
theorem actual0230at250 : fitRange 2 3 0 c0230 250 10 = true := by decide +kernel
theorem actual0230at260 : fitRange 2 3 0 c0230 260 10 = true := by decide +kernel
theorem actual0230at270 : fitRange 2 3 0 c0230 270 10 = true := by decide +kernel
theorem actual0230at280 : fitRange 2 3 0 c0230 280 4 = true := by decide +kernel

theorem fitted0230 : Fitted 2 3 0 c0230 := by
  have h : central 2 3 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0230at0 (fit_append (x:=10) (y:=10) actual0230at10 actual0230at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0230at30 actual0230at40) (fit_append (x:=10) (y:=10) actual0230at50 actual0230at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0230at70 (fit_append (x:=10) (y:=10) actual0230at80 actual0230at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0230at100 actual0230at110) (fit_append (x:=10) (y:=10) actual0230at120 actual0230at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0230at140 (fit_append (x:=10) (y:=10) actual0230at150 actual0230at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0230at170 actual0230at180) (fit_append (x:=10) (y:=10) actual0230at190 actual0230at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0230at210 actual0230at220) (fit_append (x:=10) (y:=10) actual0230at230 actual0230at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0230at250 actual0230at260) (fit_append (x:=10) (y:=4) actual0230at270 actual0230at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0230
