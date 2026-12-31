import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0700

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0700at0 : fitRange 7 0 0 c0700 0 10 = true := by decide +kernel
theorem actual0700at10 : fitRange 7 0 0 c0700 10 10 = true := by decide +kernel
theorem actual0700at20 : fitRange 7 0 0 c0700 20 10 = true := by decide +kernel
theorem actual0700at30 : fitRange 7 0 0 c0700 30 10 = true := by decide +kernel
theorem actual0700at40 : fitRange 7 0 0 c0700 40 10 = true := by decide +kernel
theorem actual0700at50 : fitRange 7 0 0 c0700 50 10 = true := by decide +kernel
theorem actual0700at60 : fitRange 7 0 0 c0700 60 10 = true := by decide +kernel
theorem actual0700at70 : fitRange 7 0 0 c0700 70 10 = true := by decide +kernel
theorem actual0700at80 : fitRange 7 0 0 c0700 80 10 = true := by decide +kernel
theorem actual0700at90 : fitRange 7 0 0 c0700 90 10 = true := by decide +kernel
theorem actual0700at100 : fitRange 7 0 0 c0700 100 10 = true := by decide +kernel
theorem actual0700at110 : fitRange 7 0 0 c0700 110 10 = true := by decide +kernel
theorem actual0700at120 : fitRange 7 0 0 c0700 120 10 = true := by decide +kernel
theorem actual0700at130 : fitRange 7 0 0 c0700 130 10 = true := by decide +kernel
theorem actual0700at140 : fitRange 7 0 0 c0700 140 10 = true := by decide +kernel
theorem actual0700at150 : fitRange 7 0 0 c0700 150 10 = true := by decide +kernel
theorem actual0700at160 : fitRange 7 0 0 c0700 160 10 = true := by decide +kernel
theorem actual0700at170 : fitRange 7 0 0 c0700 170 10 = true := by decide +kernel
theorem actual0700at180 : fitRange 7 0 0 c0700 180 10 = true := by decide +kernel
theorem actual0700at190 : fitRange 7 0 0 c0700 190 10 = true := by decide +kernel
theorem actual0700at200 : fitRange 7 0 0 c0700 200 10 = true := by decide +kernel
theorem actual0700at210 : fitRange 7 0 0 c0700 210 10 = true := by decide +kernel
theorem actual0700at220 : fitRange 7 0 0 c0700 220 10 = true := by decide +kernel
theorem actual0700at230 : fitRange 7 0 0 c0700 230 10 = true := by decide +kernel
theorem actual0700at240 : fitRange 7 0 0 c0700 240 10 = true := by decide +kernel
theorem actual0700at250 : fitRange 7 0 0 c0700 250 10 = true := by decide +kernel
theorem actual0700at260 : fitRange 7 0 0 c0700 260 10 = true := by decide +kernel
theorem actual0700at270 : fitRange 7 0 0 c0700 270 10 = true := by decide +kernel
theorem actual0700at280 : fitRange 7 0 0 c0700 280 10 = true := by decide +kernel
theorem actual0700at290 : fitRange 7 0 0 c0700 290 10 = true := by decide +kernel
theorem actual0700at300 : fitRange 7 0 0 c0700 300 4 = true := by decide +kernel

theorem fitted0700 : Fitted 7 0 0 c0700 := by
  have h : central 7 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0700at0 (fit_append (x:=10) (y:=10) actual0700at10 actual0700at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0700at30 actual0700at40) (fit_append (x:=10) (y:=10) actual0700at50 actual0700at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0700at70 actual0700at80) (fit_append (x:=10) (y:=10) actual0700at90 actual0700at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0700at110 actual0700at120) (fit_append (x:=10) (y:=10) actual0700at130 actual0700at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0700at150 actual0700at160) (fit_append (x:=10) (y:=10) actual0700at170 actual0700at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0700at190 actual0700at200) (fit_append (x:=10) (y:=10) actual0700at210 actual0700at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0700at230 actual0700at240) (fit_append (x:=10) (y:=10) actual0700at250 actual0700at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0700at270 actual0700at280) (fit_append (x:=10) (y:=4) actual0700at290 actual0700at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0700
