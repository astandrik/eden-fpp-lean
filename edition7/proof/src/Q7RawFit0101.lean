import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0101

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0101at0 : fitRange 1 0 1 c0101 0 10 = true := by decide +kernel
theorem actual0101at10 : fitRange 1 0 1 c0101 10 10 = true := by decide +kernel
theorem actual0101at20 : fitRange 1 0 1 c0101 20 10 = true := by decide +kernel
theorem actual0101at30 : fitRange 1 0 1 c0101 30 10 = true := by decide +kernel
theorem actual0101at40 : fitRange 1 0 1 c0101 40 10 = true := by decide +kernel
theorem actual0101at50 : fitRange 1 0 1 c0101 50 10 = true := by decide +kernel
theorem actual0101at60 : fitRange 1 0 1 c0101 60 10 = true := by decide +kernel
theorem actual0101at70 : fitRange 1 0 1 c0101 70 10 = true := by decide +kernel
theorem actual0101at80 : fitRange 1 0 1 c0101 80 10 = true := by decide +kernel
theorem actual0101at90 : fitRange 1 0 1 c0101 90 10 = true := by decide +kernel
theorem actual0101at100 : fitRange 1 0 1 c0101 100 10 = true := by decide +kernel
theorem actual0101at110 : fitRange 1 0 1 c0101 110 10 = true := by decide +kernel
theorem actual0101at120 : fitRange 1 0 1 c0101 120 10 = true := by decide +kernel
theorem actual0101at130 : fitRange 1 0 1 c0101 130 10 = true := by decide +kernel
theorem actual0101at140 : fitRange 1 0 1 c0101 140 10 = true := by decide +kernel
theorem actual0101at150 : fitRange 1 0 1 c0101 150 10 = true := by decide +kernel
theorem actual0101at160 : fitRange 1 0 1 c0101 160 10 = true := by decide +kernel
theorem actual0101at170 : fitRange 1 0 1 c0101 170 10 = true := by decide +kernel
theorem actual0101at180 : fitRange 1 0 1 c0101 180 10 = true := by decide +kernel
theorem actual0101at190 : fitRange 1 0 1 c0101 190 10 = true := by decide +kernel
theorem actual0101at200 : fitRange 1 0 1 c0101 200 10 = true := by decide +kernel
theorem actual0101at210 : fitRange 1 0 1 c0101 210 10 = true := by decide +kernel
theorem actual0101at220 : fitRange 1 0 1 c0101 220 10 = true := by decide +kernel
theorem actual0101at230 : fitRange 1 0 1 c0101 230 10 = true := by decide +kernel
theorem actual0101at240 : fitRange 1 0 1 c0101 240 10 = true := by decide +kernel
theorem actual0101at250 : fitRange 1 0 1 c0101 250 10 = true := by decide +kernel
theorem actual0101at260 : fitRange 1 0 1 c0101 260 10 = true := by decide +kernel
theorem actual0101at270 : fitRange 1 0 1 c0101 270 10 = true := by decide +kernel

theorem fitted0101 : Fitted 1 0 1 c0101 := by
  have h : central 1 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0101at0 (fit_append (x:=10) (y:=10) actual0101at10 actual0101at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0101at30 actual0101at40) (fit_append (x:=10) (y:=10) actual0101at50 actual0101at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0101at70 (fit_append (x:=10) (y:=10) actual0101at80 actual0101at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0101at100 actual0101at110) (fit_append (x:=10) (y:=10) actual0101at120 actual0101at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0101at140 (fit_append (x:=10) (y:=10) actual0101at150 actual0101at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0101at170 actual0101at180) (fit_append (x:=10) (y:=10) actual0101at190 actual0101at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0101at210 (fit_append (x:=10) (y:=10) actual0101at220 actual0101at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0101at240 actual0101at250) (fit_append (x:=10) (y:=10) actual0101at260 actual0101at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0101
