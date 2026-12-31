import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0822

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0822at0 : fitRange 8 2 2 c0822 0 10 = true := by decide +kernel
theorem actual0822at10 : fitRange 8 2 2 c0822 10 10 = true := by decide +kernel
theorem actual0822at20 : fitRange 8 2 2 c0822 20 10 = true := by decide +kernel
theorem actual0822at30 : fitRange 8 2 2 c0822 30 10 = true := by decide +kernel
theorem actual0822at40 : fitRange 8 2 2 c0822 40 10 = true := by decide +kernel
theorem actual0822at50 : fitRange 8 2 2 c0822 50 10 = true := by decide +kernel
theorem actual0822at60 : fitRange 8 2 2 c0822 60 10 = true := by decide +kernel
theorem actual0822at70 : fitRange 8 2 2 c0822 70 10 = true := by decide +kernel
theorem actual0822at80 : fitRange 8 2 2 c0822 80 10 = true := by decide +kernel
theorem actual0822at90 : fitRange 8 2 2 c0822 90 10 = true := by decide +kernel
theorem actual0822at100 : fitRange 8 2 2 c0822 100 10 = true := by decide +kernel
theorem actual0822at110 : fitRange 8 2 2 c0822 110 10 = true := by decide +kernel
theorem actual0822at120 : fitRange 8 2 2 c0822 120 10 = true := by decide +kernel
theorem actual0822at130 : fitRange 8 2 2 c0822 130 10 = true := by decide +kernel
theorem actual0822at140 : fitRange 8 2 2 c0822 140 10 = true := by decide +kernel
theorem actual0822at150 : fitRange 8 2 2 c0822 150 10 = true := by decide +kernel
theorem actual0822at160 : fitRange 8 2 2 c0822 160 10 = true := by decide +kernel
theorem actual0822at170 : fitRange 8 2 2 c0822 170 10 = true := by decide +kernel
theorem actual0822at180 : fitRange 8 2 2 c0822 180 10 = true := by decide +kernel
theorem actual0822at190 : fitRange 8 2 2 c0822 190 10 = true := by decide +kernel
theorem actual0822at200 : fitRange 8 2 2 c0822 200 10 = true := by decide +kernel
theorem actual0822at210 : fitRange 8 2 2 c0822 210 10 = true := by decide +kernel
theorem actual0822at220 : fitRange 8 2 2 c0822 220 10 = true := by decide +kernel
theorem actual0822at230 : fitRange 8 2 2 c0822 230 10 = true := by decide +kernel
theorem actual0822at240 : fitRange 8 2 2 c0822 240 10 = true := by decide +kernel
theorem actual0822at250 : fitRange 8 2 2 c0822 250 10 = true := by decide +kernel
theorem actual0822at260 : fitRange 8 2 2 c0822 260 10 = true := by decide +kernel
theorem actual0822at270 : fitRange 8 2 2 c0822 270 10 = true := by decide +kernel
theorem actual0822at280 : fitRange 8 2 2 c0822 280 10 = true := by decide +kernel
theorem actual0822at290 : fitRange 8 2 2 c0822 290 10 = true := by decide +kernel
theorem actual0822at300 : fitRange 8 2 2 c0822 300 8 = true := by decide +kernel

theorem fitted0822 : Fitted 8 2 2 c0822 := by
  have h : central 8 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0822at0 (fit_append (x:=10) (y:=10) actual0822at10 actual0822at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0822at30 actual0822at40) (fit_append (x:=10) (y:=10) actual0822at50 actual0822at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0822at70 actual0822at80) (fit_append (x:=10) (y:=10) actual0822at90 actual0822at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0822at110 actual0822at120) (fit_append (x:=10) (y:=10) actual0822at130 actual0822at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0822at150 actual0822at160) (fit_append (x:=10) (y:=10) actual0822at170 actual0822at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0822at190 actual0822at200) (fit_append (x:=10) (y:=10) actual0822at210 actual0822at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0822at230 actual0822at240) (fit_append (x:=10) (y:=10) actual0822at250 actual0822at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0822at270 actual0822at280) (fit_append (x:=10) (y:=8) actual0822at290 actual0822at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0822
