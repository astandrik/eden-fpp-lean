import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0533

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0533at0 : fitRange 5 3 3 c0533 0 10 = true := by decide +kernel
theorem actual0533at10 : fitRange 5 3 3 c0533 10 10 = true := by decide +kernel
theorem actual0533at20 : fitRange 5 3 3 c0533 20 10 = true := by decide +kernel
theorem actual0533at30 : fitRange 5 3 3 c0533 30 10 = true := by decide +kernel
theorem actual0533at40 : fitRange 5 3 3 c0533 40 10 = true := by decide +kernel
theorem actual0533at50 : fitRange 5 3 3 c0533 50 10 = true := by decide +kernel
theorem actual0533at60 : fitRange 5 3 3 c0533 60 10 = true := by decide +kernel
theorem actual0533at70 : fitRange 5 3 3 c0533 70 10 = true := by decide +kernel
theorem actual0533at80 : fitRange 5 3 3 c0533 80 10 = true := by decide +kernel
theorem actual0533at90 : fitRange 5 3 3 c0533 90 10 = true := by decide +kernel
theorem actual0533at100 : fitRange 5 3 3 c0533 100 10 = true := by decide +kernel
theorem actual0533at110 : fitRange 5 3 3 c0533 110 10 = true := by decide +kernel
theorem actual0533at120 : fitRange 5 3 3 c0533 120 10 = true := by decide +kernel
theorem actual0533at130 : fitRange 5 3 3 c0533 130 10 = true := by decide +kernel
theorem actual0533at140 : fitRange 5 3 3 c0533 140 10 = true := by decide +kernel
theorem actual0533at150 : fitRange 5 3 3 c0533 150 10 = true := by decide +kernel
theorem actual0533at160 : fitRange 5 3 3 c0533 160 10 = true := by decide +kernel
theorem actual0533at170 : fitRange 5 3 3 c0533 170 10 = true := by decide +kernel
theorem actual0533at180 : fitRange 5 3 3 c0533 180 10 = true := by decide +kernel
theorem actual0533at190 : fitRange 5 3 3 c0533 190 10 = true := by decide +kernel
theorem actual0533at200 : fitRange 5 3 3 c0533 200 10 = true := by decide +kernel
theorem actual0533at210 : fitRange 5 3 3 c0533 210 10 = true := by decide +kernel
theorem actual0533at220 : fitRange 5 3 3 c0533 220 10 = true := by decide +kernel
theorem actual0533at230 : fitRange 5 3 3 c0533 230 10 = true := by decide +kernel
theorem actual0533at240 : fitRange 5 3 3 c0533 240 10 = true := by decide +kernel
theorem actual0533at250 : fitRange 5 3 3 c0533 250 10 = true := by decide +kernel
theorem actual0533at260 : fitRange 5 3 3 c0533 260 10 = true := by decide +kernel
theorem actual0533at270 : fitRange 5 3 3 c0533 270 10 = true := by decide +kernel
theorem actual0533at280 : fitRange 5 3 3 c0533 280 10 = true := by decide +kernel
theorem actual0533at290 : fitRange 5 3 3 c0533 290 6 = true := by decide +kernel

theorem fitted0533 : Fitted 5 3 3 c0533 := by
  have h : central 5 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0533at0 (fit_append (x:=10) (y:=10) actual0533at10 actual0533at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0533at30 actual0533at40) (fit_append (x:=10) (y:=10) actual0533at50 actual0533at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0533at70 actual0533at80) (fit_append (x:=10) (y:=10) actual0533at90 actual0533at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0533at110 actual0533at120) (fit_append (x:=10) (y:=10) actual0533at130 actual0533at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0533at150 (fit_append (x:=10) (y:=10) actual0533at160 actual0533at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0533at180 actual0533at190) (fit_append (x:=10) (y:=10) actual0533at200 actual0533at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0533at220 actual0533at230) (fit_append (x:=10) (y:=10) actual0533at240 actual0533at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0533at260 actual0533at270) (fit_append (x:=10) (y:=6) actual0533at280 actual0533at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0533
