import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0111

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0111at0 : fitRange 1 1 1 c0111 0 10 = true := by decide +kernel
theorem actual0111at10 : fitRange 1 1 1 c0111 10 10 = true := by decide +kernel
theorem actual0111at20 : fitRange 1 1 1 c0111 20 10 = true := by decide +kernel
theorem actual0111at30 : fitRange 1 1 1 c0111 30 10 = true := by decide +kernel
theorem actual0111at40 : fitRange 1 1 1 c0111 40 10 = true := by decide +kernel
theorem actual0111at50 : fitRange 1 1 1 c0111 50 10 = true := by decide +kernel
theorem actual0111at60 : fitRange 1 1 1 c0111 60 10 = true := by decide +kernel
theorem actual0111at70 : fitRange 1 1 1 c0111 70 10 = true := by decide +kernel
theorem actual0111at80 : fitRange 1 1 1 c0111 80 10 = true := by decide +kernel
theorem actual0111at90 : fitRange 1 1 1 c0111 90 10 = true := by decide +kernel
theorem actual0111at100 : fitRange 1 1 1 c0111 100 10 = true := by decide +kernel
theorem actual0111at110 : fitRange 1 1 1 c0111 110 10 = true := by decide +kernel
theorem actual0111at120 : fitRange 1 1 1 c0111 120 10 = true := by decide +kernel
theorem actual0111at130 : fitRange 1 1 1 c0111 130 10 = true := by decide +kernel
theorem actual0111at140 : fitRange 1 1 1 c0111 140 10 = true := by decide +kernel
theorem actual0111at150 : fitRange 1 1 1 c0111 150 10 = true := by decide +kernel
theorem actual0111at160 : fitRange 1 1 1 c0111 160 10 = true := by decide +kernel
theorem actual0111at170 : fitRange 1 1 1 c0111 170 10 = true := by decide +kernel
theorem actual0111at180 : fitRange 1 1 1 c0111 180 10 = true := by decide +kernel
theorem actual0111at190 : fitRange 1 1 1 c0111 190 10 = true := by decide +kernel
theorem actual0111at200 : fitRange 1 1 1 c0111 200 10 = true := by decide +kernel
theorem actual0111at210 : fitRange 1 1 1 c0111 210 10 = true := by decide +kernel
theorem actual0111at220 : fitRange 1 1 1 c0111 220 10 = true := by decide +kernel
theorem actual0111at230 : fitRange 1 1 1 c0111 230 10 = true := by decide +kernel
theorem actual0111at240 : fitRange 1 1 1 c0111 240 10 = true := by decide +kernel
theorem actual0111at250 : fitRange 1 1 1 c0111 250 10 = true := by decide +kernel
theorem actual0111at260 : fitRange 1 1 1 c0111 260 10 = true := by decide +kernel
theorem actual0111at270 : fitRange 1 1 1 c0111 270 10 = true := by decide +kernel

theorem fitted0111 : Fitted 1 1 1 c0111 := by
  have h : central 1 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=140) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0111at0 (fit_append (x:=10) (y:=10) actual0111at10 actual0111at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0111at30 actual0111at40) (fit_append (x:=10) (y:=10) actual0111at50 actual0111at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0111at70 (fit_append (x:=10) (y:=10) actual0111at80 actual0111at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0111at100 actual0111at110) (fit_append (x:=10) (y:=10) actual0111at120 actual0111at130)))) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0111at140 (fit_append (x:=10) (y:=10) actual0111at150 actual0111at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0111at170 actual0111at180) (fit_append (x:=10) (y:=10) actual0111at190 actual0111at200))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0111at210 (fit_append (x:=10) (y:=10) actual0111at220 actual0111at230)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0111at240 actual0111at250) (fit_append (x:=10) (y:=10) actual0111at260 actual0111at270))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0111
