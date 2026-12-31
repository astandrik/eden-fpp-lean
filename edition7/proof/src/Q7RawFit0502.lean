import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0502

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0502at0 : fitRange 5 0 2 c0502 0 10 = true := by decide +kernel
theorem actual0502at10 : fitRange 5 0 2 c0502 10 10 = true := by decide +kernel
theorem actual0502at20 : fitRange 5 0 2 c0502 20 10 = true := by decide +kernel
theorem actual0502at30 : fitRange 5 0 2 c0502 30 10 = true := by decide +kernel
theorem actual0502at40 : fitRange 5 0 2 c0502 40 10 = true := by decide +kernel
theorem actual0502at50 : fitRange 5 0 2 c0502 50 10 = true := by decide +kernel
theorem actual0502at60 : fitRange 5 0 2 c0502 60 10 = true := by decide +kernel
theorem actual0502at70 : fitRange 5 0 2 c0502 70 10 = true := by decide +kernel
theorem actual0502at80 : fitRange 5 0 2 c0502 80 10 = true := by decide +kernel
theorem actual0502at90 : fitRange 5 0 2 c0502 90 10 = true := by decide +kernel
theorem actual0502at100 : fitRange 5 0 2 c0502 100 10 = true := by decide +kernel
theorem actual0502at110 : fitRange 5 0 2 c0502 110 10 = true := by decide +kernel
theorem actual0502at120 : fitRange 5 0 2 c0502 120 10 = true := by decide +kernel
theorem actual0502at130 : fitRange 5 0 2 c0502 130 10 = true := by decide +kernel
theorem actual0502at140 : fitRange 5 0 2 c0502 140 10 = true := by decide +kernel
theorem actual0502at150 : fitRange 5 0 2 c0502 150 10 = true := by decide +kernel
theorem actual0502at160 : fitRange 5 0 2 c0502 160 10 = true := by decide +kernel
theorem actual0502at170 : fitRange 5 0 2 c0502 170 10 = true := by decide +kernel
theorem actual0502at180 : fitRange 5 0 2 c0502 180 10 = true := by decide +kernel
theorem actual0502at190 : fitRange 5 0 2 c0502 190 10 = true := by decide +kernel
theorem actual0502at200 : fitRange 5 0 2 c0502 200 10 = true := by decide +kernel
theorem actual0502at210 : fitRange 5 0 2 c0502 210 10 = true := by decide +kernel
theorem actual0502at220 : fitRange 5 0 2 c0502 220 10 = true := by decide +kernel
theorem actual0502at230 : fitRange 5 0 2 c0502 230 10 = true := by decide +kernel
theorem actual0502at240 : fitRange 5 0 2 c0502 240 10 = true := by decide +kernel
theorem actual0502at250 : fitRange 5 0 2 c0502 250 10 = true := by decide +kernel
theorem actual0502at260 : fitRange 5 0 2 c0502 260 10 = true := by decide +kernel
theorem actual0502at270 : fitRange 5 0 2 c0502 270 10 = true := by decide +kernel
theorem actual0502at280 : fitRange 5 0 2 c0502 280 10 = true := by decide +kernel
theorem actual0502at290 : fitRange 5 0 2 c0502 290 6 = true := by decide +kernel

theorem fitted0502 : Fitted 5 0 2 c0502 := by
  have h : central 5 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0502at0 (fit_append (x:=10) (y:=10) actual0502at10 actual0502at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0502at30 actual0502at40) (fit_append (x:=10) (y:=10) actual0502at50 actual0502at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0502at70 actual0502at80) (fit_append (x:=10) (y:=10) actual0502at90 actual0502at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0502at110 actual0502at120) (fit_append (x:=10) (y:=10) actual0502at130 actual0502at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0502at150 (fit_append (x:=10) (y:=10) actual0502at160 actual0502at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0502at180 actual0502at190) (fit_append (x:=10) (y:=10) actual0502at200 actual0502at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0502at220 actual0502at230) (fit_append (x:=10) (y:=10) actual0502at240 actual0502at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0502at260 actual0502at270) (fit_append (x:=10) (y:=6) actual0502at280 actual0502at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0502
