import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0321

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0321at0 : fitRange 3 2 1 c0321 0 10 = true := by decide +kernel
theorem actual0321at10 : fitRange 3 2 1 c0321 10 10 = true := by decide +kernel
theorem actual0321at20 : fitRange 3 2 1 c0321 20 10 = true := by decide +kernel
theorem actual0321at30 : fitRange 3 2 1 c0321 30 10 = true := by decide +kernel
theorem actual0321at40 : fitRange 3 2 1 c0321 40 10 = true := by decide +kernel
theorem actual0321at50 : fitRange 3 2 1 c0321 50 10 = true := by decide +kernel
theorem actual0321at60 : fitRange 3 2 1 c0321 60 10 = true := by decide +kernel
theorem actual0321at70 : fitRange 3 2 1 c0321 70 10 = true := by decide +kernel
theorem actual0321at80 : fitRange 3 2 1 c0321 80 10 = true := by decide +kernel
theorem actual0321at90 : fitRange 3 2 1 c0321 90 10 = true := by decide +kernel
theorem actual0321at100 : fitRange 3 2 1 c0321 100 10 = true := by decide +kernel
theorem actual0321at110 : fitRange 3 2 1 c0321 110 10 = true := by decide +kernel
theorem actual0321at120 : fitRange 3 2 1 c0321 120 10 = true := by decide +kernel
theorem actual0321at130 : fitRange 3 2 1 c0321 130 10 = true := by decide +kernel
theorem actual0321at140 : fitRange 3 2 1 c0321 140 10 = true := by decide +kernel
theorem actual0321at150 : fitRange 3 2 1 c0321 150 10 = true := by decide +kernel
theorem actual0321at160 : fitRange 3 2 1 c0321 160 10 = true := by decide +kernel
theorem actual0321at170 : fitRange 3 2 1 c0321 170 10 = true := by decide +kernel
theorem actual0321at180 : fitRange 3 2 1 c0321 180 10 = true := by decide +kernel
theorem actual0321at190 : fitRange 3 2 1 c0321 190 10 = true := by decide +kernel
theorem actual0321at200 : fitRange 3 2 1 c0321 200 10 = true := by decide +kernel
theorem actual0321at210 : fitRange 3 2 1 c0321 210 10 = true := by decide +kernel
theorem actual0321at220 : fitRange 3 2 1 c0321 220 10 = true := by decide +kernel
theorem actual0321at230 : fitRange 3 2 1 c0321 230 10 = true := by decide +kernel
theorem actual0321at240 : fitRange 3 2 1 c0321 240 10 = true := by decide +kernel
theorem actual0321at250 : fitRange 3 2 1 c0321 250 10 = true := by decide +kernel
theorem actual0321at260 : fitRange 3 2 1 c0321 260 10 = true := by decide +kernel
theorem actual0321at270 : fitRange 3 2 1 c0321 270 10 = true := by decide +kernel
theorem actual0321at280 : fitRange 3 2 1 c0321 280 8 = true := by decide +kernel

theorem fitted0321 : Fitted 3 2 1 c0321 := by
  have h : central 3 2 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0321at0 (fit_append (x:=10) (y:=10) actual0321at10 actual0321at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0321at30 actual0321at40) (fit_append (x:=10) (y:=10) actual0321at50 actual0321at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0321at70 (fit_append (x:=10) (y:=10) actual0321at80 actual0321at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0321at100 actual0321at110) (fit_append (x:=10) (y:=10) actual0321at120 actual0321at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0321at140 (fit_append (x:=10) (y:=10) actual0321at150 actual0321at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0321at170 actual0321at180) (fit_append (x:=10) (y:=10) actual0321at190 actual0321at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0321at210 actual0321at220) (fit_append (x:=10) (y:=10) actual0321at230 actual0321at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0321at250 actual0321at260) (fit_append (x:=10) (y:=8) actual0321at270 actual0321at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0321
