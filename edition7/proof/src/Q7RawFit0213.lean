import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0213

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0213at0 : fitRange 2 1 3 c0213 0 10 = true := by decide +kernel
theorem actual0213at10 : fitRange 2 1 3 c0213 10 10 = true := by decide +kernel
theorem actual0213at20 : fitRange 2 1 3 c0213 20 10 = true := by decide +kernel
theorem actual0213at30 : fitRange 2 1 3 c0213 30 10 = true := by decide +kernel
theorem actual0213at40 : fitRange 2 1 3 c0213 40 10 = true := by decide +kernel
theorem actual0213at50 : fitRange 2 1 3 c0213 50 10 = true := by decide +kernel
theorem actual0213at60 : fitRange 2 1 3 c0213 60 10 = true := by decide +kernel
theorem actual0213at70 : fitRange 2 1 3 c0213 70 10 = true := by decide +kernel
theorem actual0213at80 : fitRange 2 1 3 c0213 80 10 = true := by decide +kernel
theorem actual0213at90 : fitRange 2 1 3 c0213 90 10 = true := by decide +kernel
theorem actual0213at100 : fitRange 2 1 3 c0213 100 10 = true := by decide +kernel
theorem actual0213at110 : fitRange 2 1 3 c0213 110 10 = true := by decide +kernel
theorem actual0213at120 : fitRange 2 1 3 c0213 120 10 = true := by decide +kernel
theorem actual0213at130 : fitRange 2 1 3 c0213 130 10 = true := by decide +kernel
theorem actual0213at140 : fitRange 2 1 3 c0213 140 10 = true := by decide +kernel
theorem actual0213at150 : fitRange 2 1 3 c0213 150 10 = true := by decide +kernel
theorem actual0213at160 : fitRange 2 1 3 c0213 160 10 = true := by decide +kernel
theorem actual0213at170 : fitRange 2 1 3 c0213 170 10 = true := by decide +kernel
theorem actual0213at180 : fitRange 2 1 3 c0213 180 10 = true := by decide +kernel
theorem actual0213at190 : fitRange 2 1 3 c0213 190 10 = true := by decide +kernel
theorem actual0213at200 : fitRange 2 1 3 c0213 200 10 = true := by decide +kernel
theorem actual0213at210 : fitRange 2 1 3 c0213 210 10 = true := by decide +kernel
theorem actual0213at220 : fitRange 2 1 3 c0213 220 10 = true := by decide +kernel
theorem actual0213at230 : fitRange 2 1 3 c0213 230 10 = true := by decide +kernel
theorem actual0213at240 : fitRange 2 1 3 c0213 240 10 = true := by decide +kernel
theorem actual0213at250 : fitRange 2 1 3 c0213 250 10 = true := by decide +kernel
theorem actual0213at260 : fitRange 2 1 3 c0213 260 10 = true := by decide +kernel
theorem actual0213at270 : fitRange 2 1 3 c0213 270 10 = true := by decide +kernel
theorem actual0213at280 : fitRange 2 1 3 c0213 280 4 = true := by decide +kernel

theorem fitted0213 : Fitted 2 1 3 c0213 := by
  have h : central 2 1 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0213at0 (fit_append (x:=10) (y:=10) actual0213at10 actual0213at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0213at30 actual0213at40) (fit_append (x:=10) (y:=10) actual0213at50 actual0213at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0213at70 (fit_append (x:=10) (y:=10) actual0213at80 actual0213at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0213at100 actual0213at110) (fit_append (x:=10) (y:=10) actual0213at120 actual0213at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0213at140 (fit_append (x:=10) (y:=10) actual0213at150 actual0213at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0213at170 actual0213at180) (fit_append (x:=10) (y:=10) actual0213at190 actual0213at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0213at210 actual0213at220) (fit_append (x:=10) (y:=10) actual0213at230 actual0213at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0213at250 actual0213at260) (fit_append (x:=10) (y:=4) actual0213at270 actual0213at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0213
