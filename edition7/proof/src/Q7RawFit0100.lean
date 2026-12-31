import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0100

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0100at0 : fitRange 1 0 0 c0100 0 10 = true := by decide +kernel
theorem actual0100at10 : fitRange 1 0 0 c0100 10 10 = true := by decide +kernel
theorem actual0100at20 : fitRange 1 0 0 c0100 20 10 = true := by decide +kernel
theorem actual0100at30 : fitRange 1 0 0 c0100 30 10 = true := by decide +kernel
theorem actual0100at40 : fitRange 1 0 0 c0100 40 10 = true := by decide +kernel
theorem actual0100at50 : fitRange 1 0 0 c0100 50 10 = true := by decide +kernel
theorem actual0100at60 : fitRange 1 0 0 c0100 60 10 = true := by decide +kernel
theorem actual0100at70 : fitRange 1 0 0 c0100 70 10 = true := by decide +kernel
theorem actual0100at80 : fitRange 1 0 0 c0100 80 10 = true := by decide +kernel
theorem actual0100at90 : fitRange 1 0 0 c0100 90 10 = true := by decide +kernel
theorem actual0100at100 : fitRange 1 0 0 c0100 100 10 = true := by decide +kernel
theorem actual0100at110 : fitRange 1 0 0 c0100 110 10 = true := by decide +kernel
theorem actual0100at120 : fitRange 1 0 0 c0100 120 10 = true := by decide +kernel
theorem actual0100at130 : fitRange 1 0 0 c0100 130 10 = true := by decide +kernel
theorem actual0100at140 : fitRange 1 0 0 c0100 140 10 = true := by decide +kernel
theorem actual0100at150 : fitRange 1 0 0 c0100 150 10 = true := by decide +kernel
theorem actual0100at160 : fitRange 1 0 0 c0100 160 10 = true := by decide +kernel
theorem actual0100at170 : fitRange 1 0 0 c0100 170 10 = true := by decide +kernel
theorem actual0100at180 : fitRange 1 0 0 c0100 180 10 = true := by decide +kernel
theorem actual0100at190 : fitRange 1 0 0 c0100 190 10 = true := by decide +kernel
theorem actual0100at200 : fitRange 1 0 0 c0100 200 10 = true := by decide +kernel
theorem actual0100at210 : fitRange 1 0 0 c0100 210 10 = true := by decide +kernel
theorem actual0100at220 : fitRange 1 0 0 c0100 220 10 = true := by decide +kernel
theorem actual0100at230 : fitRange 1 0 0 c0100 230 10 = true := by decide +kernel
theorem actual0100at240 : fitRange 1 0 0 c0100 240 10 = true := by decide +kernel
theorem actual0100at250 : fitRange 1 0 0 c0100 250 10 = true := by decide +kernel
theorem actual0100at260 : fitRange 1 0 0 c0100 260 10 = true := by decide +kernel
theorem actual0100at270 : fitRange 1 0 0 c0100 270 10 = true := by decide +kernel

theorem fitted0100 : Fitted 1 0 0 c0100 := by
  have h : central 1 0 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0100at0 (fit_append (x:=10) (y:=10) actual0100at10 actual0100at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0100at30 actual0100at40) (fit_append (x:=10) (y:=10) actual0100at50 actual0100at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0100at70 (fit_append (x:=10) (y:=10) actual0100at80 actual0100at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0100at100 actual0100at110) (fit_append (x:=10) (y:=10) actual0100at120 actual0100at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0100at140 (fit_append (x:=10) (y:=10) actual0100at150 actual0100at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0100at170 actual0100at180) (fit_append (x:=10) (y:=10) actual0100at190 actual0100at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0100at210 (fit_append (x:=10) (y:=10) actual0100at220 actual0100at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0100at240 actual0100at250) (fit_append (x:=10) (y:=10) actual0100at260 actual0100at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0100
