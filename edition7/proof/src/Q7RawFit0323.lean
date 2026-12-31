import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0323

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0323at0 : fitRange 3 2 3 c0323 0 10 = true := by decide +kernel
theorem actual0323at10 : fitRange 3 2 3 c0323 10 10 = true := by decide +kernel
theorem actual0323at20 : fitRange 3 2 3 c0323 20 10 = true := by decide +kernel
theorem actual0323at30 : fitRange 3 2 3 c0323 30 10 = true := by decide +kernel
theorem actual0323at40 : fitRange 3 2 3 c0323 40 10 = true := by decide +kernel
theorem actual0323at50 : fitRange 3 2 3 c0323 50 10 = true := by decide +kernel
theorem actual0323at60 : fitRange 3 2 3 c0323 60 10 = true := by decide +kernel
theorem actual0323at70 : fitRange 3 2 3 c0323 70 10 = true := by decide +kernel
theorem actual0323at80 : fitRange 3 2 3 c0323 80 10 = true := by decide +kernel
theorem actual0323at90 : fitRange 3 2 3 c0323 90 10 = true := by decide +kernel
theorem actual0323at100 : fitRange 3 2 3 c0323 100 10 = true := by decide +kernel
theorem actual0323at110 : fitRange 3 2 3 c0323 110 10 = true := by decide +kernel
theorem actual0323at120 : fitRange 3 2 3 c0323 120 10 = true := by decide +kernel
theorem actual0323at130 : fitRange 3 2 3 c0323 130 10 = true := by decide +kernel
theorem actual0323at140 : fitRange 3 2 3 c0323 140 10 = true := by decide +kernel
theorem actual0323at150 : fitRange 3 2 3 c0323 150 10 = true := by decide +kernel
theorem actual0323at160 : fitRange 3 2 3 c0323 160 10 = true := by decide +kernel
theorem actual0323at170 : fitRange 3 2 3 c0323 170 10 = true := by decide +kernel
theorem actual0323at180 : fitRange 3 2 3 c0323 180 10 = true := by decide +kernel
theorem actual0323at190 : fitRange 3 2 3 c0323 190 10 = true := by decide +kernel
theorem actual0323at200 : fitRange 3 2 3 c0323 200 10 = true := by decide +kernel
theorem actual0323at210 : fitRange 3 2 3 c0323 210 10 = true := by decide +kernel
theorem actual0323at220 : fitRange 3 2 3 c0323 220 10 = true := by decide +kernel
theorem actual0323at230 : fitRange 3 2 3 c0323 230 10 = true := by decide +kernel
theorem actual0323at240 : fitRange 3 2 3 c0323 240 10 = true := by decide +kernel
theorem actual0323at250 : fitRange 3 2 3 c0323 250 10 = true := by decide +kernel
theorem actual0323at260 : fitRange 3 2 3 c0323 260 10 = true := by decide +kernel
theorem actual0323at270 : fitRange 3 2 3 c0323 270 10 = true := by decide +kernel
theorem actual0323at280 : fitRange 3 2 3 c0323 280 8 = true := by decide +kernel

theorem fitted0323 : Fitted 3 2 3 c0323 := by
  have h : central 3 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=140) (y:=148) (fit_append (x:=70) (y:=70) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0323at0 (fit_append (x:=10) (y:=10) actual0323at10 actual0323at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0323at30 actual0323at40) (fit_append (x:=10) (y:=10) actual0323at50 actual0323at60))) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0323at70 (fit_append (x:=10) (y:=10) actual0323at80 actual0323at90)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0323at100 actual0323at110) (fit_append (x:=10) (y:=10) actual0323at120 actual0323at130)))) (fit_append (x:=70) (y:=78) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0323at140 (fit_append (x:=10) (y:=10) actual0323at150 actual0323at160)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0323at170 actual0323at180) (fit_append (x:=10) (y:=10) actual0323at190 actual0323at200))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0323at210 actual0323at220) (fit_append (x:=10) (y:=10) actual0323at230 actual0323at240)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0323at250 actual0323at260) (fit_append (x:=10) (y:=8) actual0323at270 actual0323at280))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0323
