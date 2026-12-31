import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0233

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0233at0 : fitRange 2 3 3 c0233 0 10 = true := by decide +kernel
theorem actual0233at10 : fitRange 2 3 3 c0233 10 10 = true := by decide +kernel
theorem actual0233at20 : fitRange 2 3 3 c0233 20 10 = true := by decide +kernel
theorem actual0233at30 : fitRange 2 3 3 c0233 30 10 = true := by decide +kernel
theorem actual0233at40 : fitRange 2 3 3 c0233 40 10 = true := by decide +kernel
theorem actual0233at50 : fitRange 2 3 3 c0233 50 10 = true := by decide +kernel
theorem actual0233at60 : fitRange 2 3 3 c0233 60 10 = true := by decide +kernel
theorem actual0233at70 : fitRange 2 3 3 c0233 70 10 = true := by decide +kernel
theorem actual0233at80 : fitRange 2 3 3 c0233 80 10 = true := by decide +kernel
theorem actual0233at90 : fitRange 2 3 3 c0233 90 10 = true := by decide +kernel
theorem actual0233at100 : fitRange 2 3 3 c0233 100 10 = true := by decide +kernel
theorem actual0233at110 : fitRange 2 3 3 c0233 110 10 = true := by decide +kernel
theorem actual0233at120 : fitRange 2 3 3 c0233 120 10 = true := by decide +kernel
theorem actual0233at130 : fitRange 2 3 3 c0233 130 10 = true := by decide +kernel
theorem actual0233at140 : fitRange 2 3 3 c0233 140 10 = true := by decide +kernel
theorem actual0233at150 : fitRange 2 3 3 c0233 150 10 = true := by decide +kernel
theorem actual0233at160 : fitRange 2 3 3 c0233 160 10 = true := by decide +kernel
theorem actual0233at170 : fitRange 2 3 3 c0233 170 10 = true := by decide +kernel
theorem actual0233at180 : fitRange 2 3 3 c0233 180 10 = true := by decide +kernel
theorem actual0233at190 : fitRange 2 3 3 c0233 190 10 = true := by decide +kernel
theorem actual0233at200 : fitRange 2 3 3 c0233 200 10 = true := by decide +kernel
theorem actual0233at210 : fitRange 2 3 3 c0233 210 10 = true := by decide +kernel
theorem actual0233at220 : fitRange 2 3 3 c0233 220 10 = true := by decide +kernel
theorem actual0233at230 : fitRange 2 3 3 c0233 230 10 = true := by decide +kernel
theorem actual0233at240 : fitRange 2 3 3 c0233 240 10 = true := by decide +kernel
theorem actual0233at250 : fitRange 2 3 3 c0233 250 10 = true := by decide +kernel
theorem actual0233at260 : fitRange 2 3 3 c0233 260 10 = true := by decide +kernel
theorem actual0233at270 : fitRange 2 3 3 c0233 270 10 = true := by decide +kernel
theorem actual0233at280 : fitRange 2 3 3 c0233 280 4 = true := by decide +kernel

theorem fitted0233 : Fitted 2 3 3 c0233 := by
  have h : central 2 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0233at0 (fit_append (x:=10) (y:=10) actual0233at10 actual0233at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0233at30 actual0233at40) (fit_append (x:=10) (y:=10) actual0233at50 actual0233at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0233at70 (fit_append (x:=10) (y:=10) actual0233at80 actual0233at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0233at100 actual0233at110) (fit_append (x:=10) (y:=10) actual0233at120 actual0233at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0233at140 (fit_append (x:=10) (y:=10) actual0233at150 actual0233at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0233at170 actual0233at180) (fit_append (x:=10) (y:=10) actual0233at190 actual0233at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0233at210 actual0233at220) (fit_append (x:=10) (y:=10) actual0233at230 actual0233at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0233at250 actual0233at260) (fit_append (x:=10) (y:=4) actual0233at270 actual0233at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0233
