import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0633

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0633at0 : fitRange 6 3 3 c0633 0 10 = true := by decide +kernel
theorem actual0633at10 : fitRange 6 3 3 c0633 10 10 = true := by decide +kernel
theorem actual0633at20 : fitRange 6 3 3 c0633 20 10 = true := by decide +kernel
theorem actual0633at30 : fitRange 6 3 3 c0633 30 10 = true := by decide +kernel
theorem actual0633at40 : fitRange 6 3 3 c0633 40 10 = true := by decide +kernel
theorem actual0633at50 : fitRange 6 3 3 c0633 50 10 = true := by decide +kernel
theorem actual0633at60 : fitRange 6 3 3 c0633 60 10 = true := by decide +kernel
theorem actual0633at70 : fitRange 6 3 3 c0633 70 10 = true := by decide +kernel
theorem actual0633at80 : fitRange 6 3 3 c0633 80 10 = true := by decide +kernel
theorem actual0633at90 : fitRange 6 3 3 c0633 90 10 = true := by decide +kernel
theorem actual0633at100 : fitRange 6 3 3 c0633 100 10 = true := by decide +kernel
theorem actual0633at110 : fitRange 6 3 3 c0633 110 10 = true := by decide +kernel
theorem actual0633at120 : fitRange 6 3 3 c0633 120 10 = true := by decide +kernel
theorem actual0633at130 : fitRange 6 3 3 c0633 130 10 = true := by decide +kernel
theorem actual0633at140 : fitRange 6 3 3 c0633 140 10 = true := by decide +kernel
theorem actual0633at150 : fitRange 6 3 3 c0633 150 10 = true := by decide +kernel
theorem actual0633at160 : fitRange 6 3 3 c0633 160 10 = true := by decide +kernel
theorem actual0633at170 : fitRange 6 3 3 c0633 170 10 = true := by decide +kernel
theorem actual0633at180 : fitRange 6 3 3 c0633 180 10 = true := by decide +kernel
theorem actual0633at190 : fitRange 6 3 3 c0633 190 10 = true := by decide +kernel
theorem actual0633at200 : fitRange 6 3 3 c0633 200 10 = true := by decide +kernel
theorem actual0633at210 : fitRange 6 3 3 c0633 210 10 = true := by decide +kernel
theorem actual0633at220 : fitRange 6 3 3 c0633 220 10 = true := by decide +kernel
theorem actual0633at230 : fitRange 6 3 3 c0633 230 10 = true := by decide +kernel
theorem actual0633at240 : fitRange 6 3 3 c0633 240 10 = true := by decide +kernel
theorem actual0633at250 : fitRange 6 3 3 c0633 250 10 = true := by decide +kernel
theorem actual0633at260 : fitRange 6 3 3 c0633 260 10 = true := by decide +kernel
theorem actual0633at270 : fitRange 6 3 3 c0633 270 10 = true := by decide +kernel
theorem actual0633at280 : fitRange 6 3 3 c0633 280 10 = true := by decide +kernel
theorem actual0633at290 : fitRange 6 3 3 c0633 290 10 = true := by decide +kernel

theorem fitted0633 : Fitted 6 3 3 c0633 := by
  have h : central 6 3 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0633at0 (fit_append (x:=10) (y:=10) actual0633at10 actual0633at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0633at30 actual0633at40) (fit_append (x:=10) (y:=10) actual0633at50 actual0633at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0633at70 actual0633at80) (fit_append (x:=10) (y:=10) actual0633at90 actual0633at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0633at110 actual0633at120) (fit_append (x:=10) (y:=10) actual0633at130 actual0633at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0633at150 (fit_append (x:=10) (y:=10) actual0633at160 actual0633at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0633at180 actual0633at190) (fit_append (x:=10) (y:=10) actual0633at200 actual0633at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0633at220 actual0633at230) (fit_append (x:=10) (y:=10) actual0633at240 actual0633at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0633at260 actual0633at270) (fit_append (x:=10) (y:=10) actual0633at280 actual0633at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0633
