import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0220

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0220at0 : fitRange 2 2 0 c0220 0 10 = true := by decide +kernel
theorem actual0220at10 : fitRange 2 2 0 c0220 10 10 = true := by decide +kernel
theorem actual0220at20 : fitRange 2 2 0 c0220 20 10 = true := by decide +kernel
theorem actual0220at30 : fitRange 2 2 0 c0220 30 10 = true := by decide +kernel
theorem actual0220at40 : fitRange 2 2 0 c0220 40 10 = true := by decide +kernel
theorem actual0220at50 : fitRange 2 2 0 c0220 50 10 = true := by decide +kernel
theorem actual0220at60 : fitRange 2 2 0 c0220 60 10 = true := by decide +kernel
theorem actual0220at70 : fitRange 2 2 0 c0220 70 10 = true := by decide +kernel
theorem actual0220at80 : fitRange 2 2 0 c0220 80 10 = true := by decide +kernel
theorem actual0220at90 : fitRange 2 2 0 c0220 90 10 = true := by decide +kernel
theorem actual0220at100 : fitRange 2 2 0 c0220 100 10 = true := by decide +kernel
theorem actual0220at110 : fitRange 2 2 0 c0220 110 10 = true := by decide +kernel
theorem actual0220at120 : fitRange 2 2 0 c0220 120 10 = true := by decide +kernel
theorem actual0220at130 : fitRange 2 2 0 c0220 130 10 = true := by decide +kernel
theorem actual0220at140 : fitRange 2 2 0 c0220 140 10 = true := by decide +kernel
theorem actual0220at150 : fitRange 2 2 0 c0220 150 10 = true := by decide +kernel
theorem actual0220at160 : fitRange 2 2 0 c0220 160 10 = true := by decide +kernel
theorem actual0220at170 : fitRange 2 2 0 c0220 170 10 = true := by decide +kernel
theorem actual0220at180 : fitRange 2 2 0 c0220 180 10 = true := by decide +kernel
theorem actual0220at190 : fitRange 2 2 0 c0220 190 10 = true := by decide +kernel
theorem actual0220at200 : fitRange 2 2 0 c0220 200 10 = true := by decide +kernel
theorem actual0220at210 : fitRange 2 2 0 c0220 210 10 = true := by decide +kernel
theorem actual0220at220 : fitRange 2 2 0 c0220 220 10 = true := by decide +kernel
theorem actual0220at230 : fitRange 2 2 0 c0220 230 10 = true := by decide +kernel
theorem actual0220at240 : fitRange 2 2 0 c0220 240 10 = true := by decide +kernel
theorem actual0220at250 : fitRange 2 2 0 c0220 250 10 = true := by decide +kernel
theorem actual0220at260 : fitRange 2 2 0 c0220 260 10 = true := by decide +kernel
theorem actual0220at270 : fitRange 2 2 0 c0220 270 10 = true := by decide +kernel
theorem actual0220at280 : fitRange 2 2 0 c0220 280 4 = true := by decide +kernel

theorem fitted0220 : Fitted 2 2 0 c0220 := by
  have h : central 2 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=144) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0220at0 (fit_append (x:=10) (y:=10) actual0220at10 actual0220at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0220at30 actual0220at40) (fit_append (x:=10) (y:=10) actual0220at50 actual0220at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0220at70 (fit_append (x:=10) (y:=10) actual0220at80 actual0220at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0220at100 actual0220at110) (fit_append (x:=10) (y:=10) actual0220at120 actual0220at130)))) (fit_append (x:=70) (y:=74) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0220at140 (fit_append (x:=10) (y:=10) actual0220at150 actual0220at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0220at170 actual0220at180) (fit_append (x:=10) (y:=10) actual0220at190 actual0220at200))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0220at210 actual0220at220) (fit_append (x:=10) (y:=10) actual0220at230 actual0220at240)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0220at250 actual0220at260) (fit_append (x:=10) (y:=4) actual0220at270 actual0220at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0220
