import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0720

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0720at0 : fitRange 7 2 0 c0720 0 10 = true := by decide +kernel
theorem actual0720at10 : fitRange 7 2 0 c0720 10 10 = true := by decide +kernel
theorem actual0720at20 : fitRange 7 2 0 c0720 20 10 = true := by decide +kernel
theorem actual0720at30 : fitRange 7 2 0 c0720 30 10 = true := by decide +kernel
theorem actual0720at40 : fitRange 7 2 0 c0720 40 10 = true := by decide +kernel
theorem actual0720at50 : fitRange 7 2 0 c0720 50 10 = true := by decide +kernel
theorem actual0720at60 : fitRange 7 2 0 c0720 60 10 = true := by decide +kernel
theorem actual0720at70 : fitRange 7 2 0 c0720 70 10 = true := by decide +kernel
theorem actual0720at80 : fitRange 7 2 0 c0720 80 10 = true := by decide +kernel
theorem actual0720at90 : fitRange 7 2 0 c0720 90 10 = true := by decide +kernel
theorem actual0720at100 : fitRange 7 2 0 c0720 100 10 = true := by decide +kernel
theorem actual0720at110 : fitRange 7 2 0 c0720 110 10 = true := by decide +kernel
theorem actual0720at120 : fitRange 7 2 0 c0720 120 10 = true := by decide +kernel
theorem actual0720at130 : fitRange 7 2 0 c0720 130 10 = true := by decide +kernel
theorem actual0720at140 : fitRange 7 2 0 c0720 140 10 = true := by decide +kernel
theorem actual0720at150 : fitRange 7 2 0 c0720 150 10 = true := by decide +kernel
theorem actual0720at160 : fitRange 7 2 0 c0720 160 10 = true := by decide +kernel
theorem actual0720at170 : fitRange 7 2 0 c0720 170 10 = true := by decide +kernel
theorem actual0720at180 : fitRange 7 2 0 c0720 180 10 = true := by decide +kernel
theorem actual0720at190 : fitRange 7 2 0 c0720 190 10 = true := by decide +kernel
theorem actual0720at200 : fitRange 7 2 0 c0720 200 10 = true := by decide +kernel
theorem actual0720at210 : fitRange 7 2 0 c0720 210 10 = true := by decide +kernel
theorem actual0720at220 : fitRange 7 2 0 c0720 220 10 = true := by decide +kernel
theorem actual0720at230 : fitRange 7 2 0 c0720 230 10 = true := by decide +kernel
theorem actual0720at240 : fitRange 7 2 0 c0720 240 10 = true := by decide +kernel
theorem actual0720at250 : fitRange 7 2 0 c0720 250 10 = true := by decide +kernel
theorem actual0720at260 : fitRange 7 2 0 c0720 260 10 = true := by decide +kernel
theorem actual0720at270 : fitRange 7 2 0 c0720 270 10 = true := by decide +kernel
theorem actual0720at280 : fitRange 7 2 0 c0720 280 10 = true := by decide +kernel
theorem actual0720at290 : fitRange 7 2 0 c0720 290 10 = true := by decide +kernel
theorem actual0720at300 : fitRange 7 2 0 c0720 300 4 = true := by decide +kernel

theorem fitted0720 : Fitted 7 2 0 c0720 := by
  have h : central 7 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0720at0 (fit_append (x:=10) (y:=10) actual0720at10 actual0720at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0720at30 actual0720at40) (fit_append (x:=10) (y:=10) actual0720at50 actual0720at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0720at70 actual0720at80) (fit_append (x:=10) (y:=10) actual0720at90 actual0720at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0720at110 actual0720at120) (fit_append (x:=10) (y:=10) actual0720at130 actual0720at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0720at150 actual0720at160) (fit_append (x:=10) (y:=10) actual0720at170 actual0720at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0720at190 actual0720at200) (fit_append (x:=10) (y:=10) actual0720at210 actual0720at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0720at230 actual0720at240) (fit_append (x:=10) (y:=10) actual0720at250 actual0720at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0720at270 actual0720at280) (fit_append (x:=10) (y:=4) actual0720at290 actual0720at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0720
