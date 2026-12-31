import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0221

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0221at0 : fitRange 2 2 1 c0221 0 10 = true := by decide +kernel
theorem actual0221at10 : fitRange 2 2 1 c0221 10 10 = true := by decide +kernel
theorem actual0221at20 : fitRange 2 2 1 c0221 20 10 = true := by decide +kernel
theorem actual0221at30 : fitRange 2 2 1 c0221 30 10 = true := by decide +kernel
theorem actual0221at40 : fitRange 2 2 1 c0221 40 10 = true := by decide +kernel
theorem actual0221at50 : fitRange 2 2 1 c0221 50 10 = true := by decide +kernel
theorem actual0221at60 : fitRange 2 2 1 c0221 60 10 = true := by decide +kernel
theorem actual0221at70 : fitRange 2 2 1 c0221 70 10 = true := by decide +kernel
theorem actual0221at80 : fitRange 2 2 1 c0221 80 10 = true := by decide +kernel
theorem actual0221at90 : fitRange 2 2 1 c0221 90 10 = true := by decide +kernel
theorem actual0221at100 : fitRange 2 2 1 c0221 100 10 = true := by decide +kernel
theorem actual0221at110 : fitRange 2 2 1 c0221 110 10 = true := by decide +kernel
theorem actual0221at120 : fitRange 2 2 1 c0221 120 10 = true := by decide +kernel
theorem actual0221at130 : fitRange 2 2 1 c0221 130 10 = true := by decide +kernel
theorem actual0221at140 : fitRange 2 2 1 c0221 140 10 = true := by decide +kernel
theorem actual0221at150 : fitRange 2 2 1 c0221 150 10 = true := by decide +kernel
theorem actual0221at160 : fitRange 2 2 1 c0221 160 10 = true := by decide +kernel
theorem actual0221at170 : fitRange 2 2 1 c0221 170 10 = true := by decide +kernel
theorem actual0221at180 : fitRange 2 2 1 c0221 180 10 = true := by decide +kernel
theorem actual0221at190 : fitRange 2 2 1 c0221 190 10 = true := by decide +kernel
theorem actual0221at200 : fitRange 2 2 1 c0221 200 10 = true := by decide +kernel
theorem actual0221at210 : fitRange 2 2 1 c0221 210 10 = true := by decide +kernel
theorem actual0221at220 : fitRange 2 2 1 c0221 220 10 = true := by decide +kernel
theorem actual0221at230 : fitRange 2 2 1 c0221 230 10 = true := by decide +kernel
theorem actual0221at240 : fitRange 2 2 1 c0221 240 10 = true := by decide +kernel
theorem actual0221at250 : fitRange 2 2 1 c0221 250 10 = true := by decide +kernel
theorem actual0221at260 : fitRange 2 2 1 c0221 260 10 = true := by decide +kernel
theorem actual0221at270 : fitRange 2 2 1 c0221 270 10 = true := by decide +kernel
theorem actual0221at280 : fitRange 2 2 1 c0221 280 4 = true := by decide +kernel

theorem fitted0221 : Fitted 2 2 1 c0221 := by
  have h : central 2 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0221at0 (fit_append (x:=10) (y:=10) actual0221at10 actual0221at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0221at30 actual0221at40) (fit_append (x:=10) (y:=10) actual0221at50 actual0221at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0221at70 (fit_append (x:=10) (y:=10) actual0221at80 actual0221at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0221at100 actual0221at110) (fit_append (x:=10) (y:=10) actual0221at120 actual0221at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0221at140 (fit_append (x:=10) (y:=10) actual0221at150 actual0221at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0221at170 actual0221at180) (fit_append (x:=10) (y:=10) actual0221at190 actual0221at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0221at210 actual0221at220) (fit_append (x:=10) (y:=10) actual0221at230 actual0221at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0221at250 actual0221at260) (fit_append (x:=10) (y:=4) actual0221at270 actual0221at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0221
