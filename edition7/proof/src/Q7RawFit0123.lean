import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0123

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0123at0 : fitRange 1 2 3 c0123 0 10 = true := by decide +kernel
theorem actual0123at10 : fitRange 1 2 3 c0123 10 10 = true := by decide +kernel
theorem actual0123at20 : fitRange 1 2 3 c0123 20 10 = true := by decide +kernel
theorem actual0123at30 : fitRange 1 2 3 c0123 30 10 = true := by decide +kernel
theorem actual0123at40 : fitRange 1 2 3 c0123 40 10 = true := by decide +kernel
theorem actual0123at50 : fitRange 1 2 3 c0123 50 10 = true := by decide +kernel
theorem actual0123at60 : fitRange 1 2 3 c0123 60 10 = true := by decide +kernel
theorem actual0123at70 : fitRange 1 2 3 c0123 70 10 = true := by decide +kernel
theorem actual0123at80 : fitRange 1 2 3 c0123 80 10 = true := by decide +kernel
theorem actual0123at90 : fitRange 1 2 3 c0123 90 10 = true := by decide +kernel
theorem actual0123at100 : fitRange 1 2 3 c0123 100 10 = true := by decide +kernel
theorem actual0123at110 : fitRange 1 2 3 c0123 110 10 = true := by decide +kernel
theorem actual0123at120 : fitRange 1 2 3 c0123 120 10 = true := by decide +kernel
theorem actual0123at130 : fitRange 1 2 3 c0123 130 10 = true := by decide +kernel
theorem actual0123at140 : fitRange 1 2 3 c0123 140 10 = true := by decide +kernel
theorem actual0123at150 : fitRange 1 2 3 c0123 150 10 = true := by decide +kernel
theorem actual0123at160 : fitRange 1 2 3 c0123 160 10 = true := by decide +kernel
theorem actual0123at170 : fitRange 1 2 3 c0123 170 10 = true := by decide +kernel
theorem actual0123at180 : fitRange 1 2 3 c0123 180 10 = true := by decide +kernel
theorem actual0123at190 : fitRange 1 2 3 c0123 190 10 = true := by decide +kernel
theorem actual0123at200 : fitRange 1 2 3 c0123 200 10 = true := by decide +kernel
theorem actual0123at210 : fitRange 1 2 3 c0123 210 10 = true := by decide +kernel
theorem actual0123at220 : fitRange 1 2 3 c0123 220 10 = true := by decide +kernel
theorem actual0123at230 : fitRange 1 2 3 c0123 230 10 = true := by decide +kernel
theorem actual0123at240 : fitRange 1 2 3 c0123 240 10 = true := by decide +kernel
theorem actual0123at250 : fitRange 1 2 3 c0123 250 10 = true := by decide +kernel
theorem actual0123at260 : fitRange 1 2 3 c0123 260 10 = true := by decide +kernel
theorem actual0123at270 : fitRange 1 2 3 c0123 270 10 = true := by decide +kernel

theorem fitted0123 : Fitted 1 2 3 c0123 := by
  have h : central 1 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0123at0 (fit_append (x:=10) (y:=10) actual0123at10 actual0123at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0123at30 actual0123at40) (fit_append (x:=10) (y:=10) actual0123at50 actual0123at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0123at70 (fit_append (x:=10) (y:=10) actual0123at80 actual0123at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0123at100 actual0123at110) (fit_append (x:=10) (y:=10) actual0123at120 actual0123at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0123at140 (fit_append (x:=10) (y:=10) actual0123at150 actual0123at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0123at170 actual0123at180) (fit_append (x:=10) (y:=10) actual0123at190 actual0123at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0123at210 (fit_append (x:=10) (y:=10) actual0123at220 actual0123at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0123at240 actual0123at250) (fit_append (x:=10) (y:=10) actual0123at260 actual0123at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0123
