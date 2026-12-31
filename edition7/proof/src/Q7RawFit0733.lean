import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0733

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0733at0 : fitRange 7 3 3 c0733 0 10 = true := by decide +kernel
theorem actual0733at10 : fitRange 7 3 3 c0733 10 10 = true := by decide +kernel
theorem actual0733at20 : fitRange 7 3 3 c0733 20 10 = true := by decide +kernel
theorem actual0733at30 : fitRange 7 3 3 c0733 30 10 = true := by decide +kernel
theorem actual0733at40 : fitRange 7 3 3 c0733 40 10 = true := by decide +kernel
theorem actual0733at50 : fitRange 7 3 3 c0733 50 10 = true := by decide +kernel
theorem actual0733at60 : fitRange 7 3 3 c0733 60 10 = true := by decide +kernel
theorem actual0733at70 : fitRange 7 3 3 c0733 70 10 = true := by decide +kernel
theorem actual0733at80 : fitRange 7 3 3 c0733 80 10 = true := by decide +kernel
theorem actual0733at90 : fitRange 7 3 3 c0733 90 10 = true := by decide +kernel
theorem actual0733at100 : fitRange 7 3 3 c0733 100 10 = true := by decide +kernel
theorem actual0733at110 : fitRange 7 3 3 c0733 110 10 = true := by decide +kernel
theorem actual0733at120 : fitRange 7 3 3 c0733 120 10 = true := by decide +kernel
theorem actual0733at130 : fitRange 7 3 3 c0733 130 10 = true := by decide +kernel
theorem actual0733at140 : fitRange 7 3 3 c0733 140 10 = true := by decide +kernel
theorem actual0733at150 : fitRange 7 3 3 c0733 150 10 = true := by decide +kernel
theorem actual0733at160 : fitRange 7 3 3 c0733 160 10 = true := by decide +kernel
theorem actual0733at170 : fitRange 7 3 3 c0733 170 10 = true := by decide +kernel
theorem actual0733at180 : fitRange 7 3 3 c0733 180 10 = true := by decide +kernel
theorem actual0733at190 : fitRange 7 3 3 c0733 190 10 = true := by decide +kernel
theorem actual0733at200 : fitRange 7 3 3 c0733 200 10 = true := by decide +kernel
theorem actual0733at210 : fitRange 7 3 3 c0733 210 10 = true := by decide +kernel
theorem actual0733at220 : fitRange 7 3 3 c0733 220 10 = true := by decide +kernel
theorem actual0733at230 : fitRange 7 3 3 c0733 230 10 = true := by decide +kernel
theorem actual0733at240 : fitRange 7 3 3 c0733 240 10 = true := by decide +kernel
theorem actual0733at250 : fitRange 7 3 3 c0733 250 10 = true := by decide +kernel
theorem actual0733at260 : fitRange 7 3 3 c0733 260 10 = true := by decide +kernel
theorem actual0733at270 : fitRange 7 3 3 c0733 270 10 = true := by decide +kernel
theorem actual0733at280 : fitRange 7 3 3 c0733 280 10 = true := by decide +kernel
theorem actual0733at290 : fitRange 7 3 3 c0733 290 10 = true := by decide +kernel
theorem actual0733at300 : fitRange 7 3 3 c0733 300 4 = true := by decide +kernel

theorem fitted0733 : Fitted 7 3 3 c0733 := by
  have h : central 7 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0733at0 (fit_append (x:=10) (y:=10) actual0733at10 actual0733at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0733at30 actual0733at40) (fit_append (x:=10) (y:=10) actual0733at50 actual0733at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0733at70 actual0733at80) (fit_append (x:=10) (y:=10) actual0733at90 actual0733at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0733at110 actual0733at120) (fit_append (x:=10) (y:=10) actual0733at130 actual0733at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0733at150 actual0733at160) (fit_append (x:=10) (y:=10) actual0733at170 actual0733at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0733at190 actual0733at200) (fit_append (x:=10) (y:=10) actual0733at210 actual0733at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0733at230 actual0733at240) (fit_append (x:=10) (y:=10) actual0733at250 actual0733at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0733at270 actual0733at280) (fit_append (x:=10) (y:=4) actual0733at290 actual0733at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0733
