import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0722

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0722at0 : fitRange 7 2 2 c0722 0 10 = true := by decide +kernel
theorem actual0722at10 : fitRange 7 2 2 c0722 10 10 = true := by decide +kernel
theorem actual0722at20 : fitRange 7 2 2 c0722 20 10 = true := by decide +kernel
theorem actual0722at30 : fitRange 7 2 2 c0722 30 10 = true := by decide +kernel
theorem actual0722at40 : fitRange 7 2 2 c0722 40 10 = true := by decide +kernel
theorem actual0722at50 : fitRange 7 2 2 c0722 50 10 = true := by decide +kernel
theorem actual0722at60 : fitRange 7 2 2 c0722 60 10 = true := by decide +kernel
theorem actual0722at70 : fitRange 7 2 2 c0722 70 10 = true := by decide +kernel
theorem actual0722at80 : fitRange 7 2 2 c0722 80 10 = true := by decide +kernel
theorem actual0722at90 : fitRange 7 2 2 c0722 90 10 = true := by decide +kernel
theorem actual0722at100 : fitRange 7 2 2 c0722 100 10 = true := by decide +kernel
theorem actual0722at110 : fitRange 7 2 2 c0722 110 10 = true := by decide +kernel
theorem actual0722at120 : fitRange 7 2 2 c0722 120 10 = true := by decide +kernel
theorem actual0722at130 : fitRange 7 2 2 c0722 130 10 = true := by decide +kernel
theorem actual0722at140 : fitRange 7 2 2 c0722 140 10 = true := by decide +kernel
theorem actual0722at150 : fitRange 7 2 2 c0722 150 10 = true := by decide +kernel
theorem actual0722at160 : fitRange 7 2 2 c0722 160 10 = true := by decide +kernel
theorem actual0722at170 : fitRange 7 2 2 c0722 170 10 = true := by decide +kernel
theorem actual0722at180 : fitRange 7 2 2 c0722 180 10 = true := by decide +kernel
theorem actual0722at190 : fitRange 7 2 2 c0722 190 10 = true := by decide +kernel
theorem actual0722at200 : fitRange 7 2 2 c0722 200 10 = true := by decide +kernel
theorem actual0722at210 : fitRange 7 2 2 c0722 210 10 = true := by decide +kernel
theorem actual0722at220 : fitRange 7 2 2 c0722 220 10 = true := by decide +kernel
theorem actual0722at230 : fitRange 7 2 2 c0722 230 10 = true := by decide +kernel
theorem actual0722at240 : fitRange 7 2 2 c0722 240 10 = true := by decide +kernel
theorem actual0722at250 : fitRange 7 2 2 c0722 250 10 = true := by decide +kernel
theorem actual0722at260 : fitRange 7 2 2 c0722 260 10 = true := by decide +kernel
theorem actual0722at270 : fitRange 7 2 2 c0722 270 10 = true := by decide +kernel
theorem actual0722at280 : fitRange 7 2 2 c0722 280 10 = true := by decide +kernel
theorem actual0722at290 : fitRange 7 2 2 c0722 290 10 = true := by decide +kernel
theorem actual0722at300 : fitRange 7 2 2 c0722 300 4 = true := by decide +kernel

theorem fitted0722 : Fitted 7 2 2 c0722 := by
  have h : central 7 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0722at0 (fit_append (x:=10) (y:=10) actual0722at10 actual0722at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0722at30 actual0722at40) (fit_append (x:=10) (y:=10) actual0722at50 actual0722at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0722at70 actual0722at80) (fit_append (x:=10) (y:=10) actual0722at90 actual0722at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0722at110 actual0722at120) (fit_append (x:=10) (y:=10) actual0722at130 actual0722at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0722at150 actual0722at160) (fit_append (x:=10) (y:=10) actual0722at170 actual0722at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0722at190 actual0722at200) (fit_append (x:=10) (y:=10) actual0722at210 actual0722at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0722at230 actual0722at240) (fit_append (x:=10) (y:=10) actual0722at250 actual0722at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0722at270 actual0722at280) (fit_append (x:=10) (y:=4) actual0722at290 actual0722at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0722
