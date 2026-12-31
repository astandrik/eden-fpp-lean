import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0723

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0723at0 : fitRange 7 2 3 c0723 0 10 = true := by decide +kernel
theorem actual0723at10 : fitRange 7 2 3 c0723 10 10 = true := by decide +kernel
theorem actual0723at20 : fitRange 7 2 3 c0723 20 10 = true := by decide +kernel
theorem actual0723at30 : fitRange 7 2 3 c0723 30 10 = true := by decide +kernel
theorem actual0723at40 : fitRange 7 2 3 c0723 40 10 = true := by decide +kernel
theorem actual0723at50 : fitRange 7 2 3 c0723 50 10 = true := by decide +kernel
theorem actual0723at60 : fitRange 7 2 3 c0723 60 10 = true := by decide +kernel
theorem actual0723at70 : fitRange 7 2 3 c0723 70 10 = true := by decide +kernel
theorem actual0723at80 : fitRange 7 2 3 c0723 80 10 = true := by decide +kernel
theorem actual0723at90 : fitRange 7 2 3 c0723 90 10 = true := by decide +kernel
theorem actual0723at100 : fitRange 7 2 3 c0723 100 10 = true := by decide +kernel
theorem actual0723at110 : fitRange 7 2 3 c0723 110 10 = true := by decide +kernel
theorem actual0723at120 : fitRange 7 2 3 c0723 120 10 = true := by decide +kernel
theorem actual0723at130 : fitRange 7 2 3 c0723 130 10 = true := by decide +kernel
theorem actual0723at140 : fitRange 7 2 3 c0723 140 10 = true := by decide +kernel
theorem actual0723at150 : fitRange 7 2 3 c0723 150 10 = true := by decide +kernel
theorem actual0723at160 : fitRange 7 2 3 c0723 160 10 = true := by decide +kernel
theorem actual0723at170 : fitRange 7 2 3 c0723 170 10 = true := by decide +kernel
theorem actual0723at180 : fitRange 7 2 3 c0723 180 10 = true := by decide +kernel
theorem actual0723at190 : fitRange 7 2 3 c0723 190 10 = true := by decide +kernel
theorem actual0723at200 : fitRange 7 2 3 c0723 200 10 = true := by decide +kernel
theorem actual0723at210 : fitRange 7 2 3 c0723 210 10 = true := by decide +kernel
theorem actual0723at220 : fitRange 7 2 3 c0723 220 10 = true := by decide +kernel
theorem actual0723at230 : fitRange 7 2 3 c0723 230 10 = true := by decide +kernel
theorem actual0723at240 : fitRange 7 2 3 c0723 240 10 = true := by decide +kernel
theorem actual0723at250 : fitRange 7 2 3 c0723 250 10 = true := by decide +kernel
theorem actual0723at260 : fitRange 7 2 3 c0723 260 10 = true := by decide +kernel
theorem actual0723at270 : fitRange 7 2 3 c0723 270 10 = true := by decide +kernel
theorem actual0723at280 : fitRange 7 2 3 c0723 280 10 = true := by decide +kernel
theorem actual0723at290 : fitRange 7 2 3 c0723 290 10 = true := by decide +kernel
theorem actual0723at300 : fitRange 7 2 3 c0723 300 4 = true := by decide +kernel

theorem fitted0723 : Fitted 7 2 3 c0723 := by
  have h : central 7 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0723at0 (fit_append (x:=10) (y:=10) actual0723at10 actual0723at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0723at30 actual0723at40) (fit_append (x:=10) (y:=10) actual0723at50 actual0723at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0723at70 actual0723at80) (fit_append (x:=10) (y:=10) actual0723at90 actual0723at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0723at110 actual0723at120) (fit_append (x:=10) (y:=10) actual0723at130 actual0723at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0723at150 actual0723at160) (fit_append (x:=10) (y:=10) actual0723at170 actual0723at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0723at190 actual0723at200) (fit_append (x:=10) (y:=10) actual0723at210 actual0723at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0723at230 actual0723at240) (fit_append (x:=10) (y:=10) actual0723at250 actual0723at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0723at270 actual0723at280) (fit_append (x:=10) (y:=4) actual0723at290 actual0723at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0723
