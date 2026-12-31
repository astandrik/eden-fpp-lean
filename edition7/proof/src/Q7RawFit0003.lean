import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0003

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0003at0 : fitRange 0 0 3 c0003 0 10 = true := by decide +kernel
theorem actual0003at10 : fitRange 0 0 3 c0003 10 10 = true := by decide +kernel
theorem actual0003at20 : fitRange 0 0 3 c0003 20 10 = true := by decide +kernel
theorem actual0003at30 : fitRange 0 0 3 c0003 30 10 = true := by decide +kernel
theorem actual0003at40 : fitRange 0 0 3 c0003 40 10 = true := by decide +kernel
theorem actual0003at50 : fitRange 0 0 3 c0003 50 10 = true := by decide +kernel
theorem actual0003at60 : fitRange 0 0 3 c0003 60 10 = true := by decide +kernel
theorem actual0003at70 : fitRange 0 0 3 c0003 70 10 = true := by decide +kernel
theorem actual0003at80 : fitRange 0 0 3 c0003 80 10 = true := by decide +kernel
theorem actual0003at90 : fitRange 0 0 3 c0003 90 10 = true := by decide +kernel
theorem actual0003at100 : fitRange 0 0 3 c0003 100 10 = true := by decide +kernel
theorem actual0003at110 : fitRange 0 0 3 c0003 110 10 = true := by decide +kernel
theorem actual0003at120 : fitRange 0 0 3 c0003 120 10 = true := by decide +kernel
theorem actual0003at130 : fitRange 0 0 3 c0003 130 10 = true := by decide +kernel
theorem actual0003at140 : fitRange 0 0 3 c0003 140 10 = true := by decide +kernel
theorem actual0003at150 : fitRange 0 0 3 c0003 150 10 = true := by decide +kernel
theorem actual0003at160 : fitRange 0 0 3 c0003 160 10 = true := by decide +kernel
theorem actual0003at170 : fitRange 0 0 3 c0003 170 10 = true := by decide +kernel
theorem actual0003at180 : fitRange 0 0 3 c0003 180 10 = true := by decide +kernel
theorem actual0003at190 : fitRange 0 0 3 c0003 190 10 = true := by decide +kernel
theorem actual0003at200 : fitRange 0 0 3 c0003 200 10 = true := by decide +kernel
theorem actual0003at210 : fitRange 0 0 3 c0003 210 10 = true := by decide +kernel
theorem actual0003at220 : fitRange 0 0 3 c0003 220 10 = true := by decide +kernel
theorem actual0003at230 : fitRange 0 0 3 c0003 230 10 = true := by decide +kernel
theorem actual0003at240 : fitRange 0 0 3 c0003 240 10 = true := by decide +kernel
theorem actual0003at250 : fitRange 0 0 3 c0003 250 10 = true := by decide +kernel
theorem actual0003at260 : fitRange 0 0 3 c0003 260 10 = true := by decide +kernel
theorem actual0003at270 : fitRange 0 0 3 c0003 270 6 = true := by decide +kernel

theorem fitted0003 : Fitted 0 0 3 c0003 := by
  have h : central 0 0 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=136) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0003at0 (fit_append (x:=10) (y:=10) actual0003at10 actual0003at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0003at30 actual0003at40) (fit_append (x:=10) (y:=10) actual0003at50 actual0003at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0003at70 (fit_append (x:=10) (y:=10) actual0003at80 actual0003at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0003at100 actual0003at110) (fit_append (x:=10) (y:=10) actual0003at120 actual0003at130)))) (fit_append (x:=70) (y:=66) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0003at140 (fit_append (x:=10) (y:=10) actual0003at150 actual0003at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0003at170 actual0003at180) (fit_append (x:=10) (y:=10) actual0003at190 actual0003at200))) (fit_append (x:=30) (y:=36) (fit_append (x:=10) (y:=20) actual0003at210 (fit_append (x:=10) (y:=10) actual0003at220 actual0003at230)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0003at240 actual0003at250) (fit_append (x:=10) (y:=6) actual0003at260 actual0003at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0003
