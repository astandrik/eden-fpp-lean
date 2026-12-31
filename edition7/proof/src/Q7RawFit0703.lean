import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0703

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0703at0 : fitRange 7 0 3 c0703 0 10 = true := by decide +kernel
theorem actual0703at10 : fitRange 7 0 3 c0703 10 10 = true := by decide +kernel
theorem actual0703at20 : fitRange 7 0 3 c0703 20 10 = true := by decide +kernel
theorem actual0703at30 : fitRange 7 0 3 c0703 30 10 = true := by decide +kernel
theorem actual0703at40 : fitRange 7 0 3 c0703 40 10 = true := by decide +kernel
theorem actual0703at50 : fitRange 7 0 3 c0703 50 10 = true := by decide +kernel
theorem actual0703at60 : fitRange 7 0 3 c0703 60 10 = true := by decide +kernel
theorem actual0703at70 : fitRange 7 0 3 c0703 70 10 = true := by decide +kernel
theorem actual0703at80 : fitRange 7 0 3 c0703 80 10 = true := by decide +kernel
theorem actual0703at90 : fitRange 7 0 3 c0703 90 10 = true := by decide +kernel
theorem actual0703at100 : fitRange 7 0 3 c0703 100 10 = true := by decide +kernel
theorem actual0703at110 : fitRange 7 0 3 c0703 110 10 = true := by decide +kernel
theorem actual0703at120 : fitRange 7 0 3 c0703 120 10 = true := by decide +kernel
theorem actual0703at130 : fitRange 7 0 3 c0703 130 10 = true := by decide +kernel
theorem actual0703at140 : fitRange 7 0 3 c0703 140 10 = true := by decide +kernel
theorem actual0703at150 : fitRange 7 0 3 c0703 150 10 = true := by decide +kernel
theorem actual0703at160 : fitRange 7 0 3 c0703 160 10 = true := by decide +kernel
theorem actual0703at170 : fitRange 7 0 3 c0703 170 10 = true := by decide +kernel
theorem actual0703at180 : fitRange 7 0 3 c0703 180 10 = true := by decide +kernel
theorem actual0703at190 : fitRange 7 0 3 c0703 190 10 = true := by decide +kernel
theorem actual0703at200 : fitRange 7 0 3 c0703 200 10 = true := by decide +kernel
theorem actual0703at210 : fitRange 7 0 3 c0703 210 10 = true := by decide +kernel
theorem actual0703at220 : fitRange 7 0 3 c0703 220 10 = true := by decide +kernel
theorem actual0703at230 : fitRange 7 0 3 c0703 230 10 = true := by decide +kernel
theorem actual0703at240 : fitRange 7 0 3 c0703 240 10 = true := by decide +kernel
theorem actual0703at250 : fitRange 7 0 3 c0703 250 10 = true := by decide +kernel
theorem actual0703at260 : fitRange 7 0 3 c0703 260 10 = true := by decide +kernel
theorem actual0703at270 : fitRange 7 0 3 c0703 270 10 = true := by decide +kernel
theorem actual0703at280 : fitRange 7 0 3 c0703 280 10 = true := by decide +kernel
theorem actual0703at290 : fitRange 7 0 3 c0703 290 10 = true := by decide +kernel
theorem actual0703at300 : fitRange 7 0 3 c0703 300 4 = true := by decide +kernel

theorem fitted0703 : Fitted 7 0 3 c0703 := by
  have h : central 7 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0703at0 (fit_append (x:=10) (y:=10) actual0703at10 actual0703at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0703at30 actual0703at40) (fit_append (x:=10) (y:=10) actual0703at50 actual0703at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0703at70 actual0703at80) (fit_append (x:=10) (y:=10) actual0703at90 actual0703at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0703at110 actual0703at120) (fit_append (x:=10) (y:=10) actual0703at130 actual0703at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0703at150 actual0703at160) (fit_append (x:=10) (y:=10) actual0703at170 actual0703at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0703at190 actual0703at200) (fit_append (x:=10) (y:=10) actual0703at210 actual0703at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0703at230 actual0703at240) (fit_append (x:=10) (y:=10) actual0703at250 actual0703at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0703at270 actual0703at280) (fit_append (x:=10) (y:=4) actual0703at290 actual0703at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0703
