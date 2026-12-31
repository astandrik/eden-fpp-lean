import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0602

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0602at0 : fitRange 6 0 2 c0602 0 10 = true := by decide +kernel
theorem actual0602at10 : fitRange 6 0 2 c0602 10 10 = true := by decide +kernel
theorem actual0602at20 : fitRange 6 0 2 c0602 20 10 = true := by decide +kernel
theorem actual0602at30 : fitRange 6 0 2 c0602 30 10 = true := by decide +kernel
theorem actual0602at40 : fitRange 6 0 2 c0602 40 10 = true := by decide +kernel
theorem actual0602at50 : fitRange 6 0 2 c0602 50 10 = true := by decide +kernel
theorem actual0602at60 : fitRange 6 0 2 c0602 60 10 = true := by decide +kernel
theorem actual0602at70 : fitRange 6 0 2 c0602 70 10 = true := by decide +kernel
theorem actual0602at80 : fitRange 6 0 2 c0602 80 10 = true := by decide +kernel
theorem actual0602at90 : fitRange 6 0 2 c0602 90 10 = true := by decide +kernel
theorem actual0602at100 : fitRange 6 0 2 c0602 100 10 = true := by decide +kernel
theorem actual0602at110 : fitRange 6 0 2 c0602 110 10 = true := by decide +kernel
theorem actual0602at120 : fitRange 6 0 2 c0602 120 10 = true := by decide +kernel
theorem actual0602at130 : fitRange 6 0 2 c0602 130 10 = true := by decide +kernel
theorem actual0602at140 : fitRange 6 0 2 c0602 140 10 = true := by decide +kernel
theorem actual0602at150 : fitRange 6 0 2 c0602 150 10 = true := by decide +kernel
theorem actual0602at160 : fitRange 6 0 2 c0602 160 10 = true := by decide +kernel
theorem actual0602at170 : fitRange 6 0 2 c0602 170 10 = true := by decide +kernel
theorem actual0602at180 : fitRange 6 0 2 c0602 180 10 = true := by decide +kernel
theorem actual0602at190 : fitRange 6 0 2 c0602 190 10 = true := by decide +kernel
theorem actual0602at200 : fitRange 6 0 2 c0602 200 10 = true := by decide +kernel
theorem actual0602at210 : fitRange 6 0 2 c0602 210 10 = true := by decide +kernel
theorem actual0602at220 : fitRange 6 0 2 c0602 220 10 = true := by decide +kernel
theorem actual0602at230 : fitRange 6 0 2 c0602 230 10 = true := by decide +kernel
theorem actual0602at240 : fitRange 6 0 2 c0602 240 10 = true := by decide +kernel
theorem actual0602at250 : fitRange 6 0 2 c0602 250 10 = true := by decide +kernel
theorem actual0602at260 : fitRange 6 0 2 c0602 260 10 = true := by decide +kernel
theorem actual0602at270 : fitRange 6 0 2 c0602 270 10 = true := by decide +kernel
theorem actual0602at280 : fitRange 6 0 2 c0602 280 10 = true := by decide +kernel
theorem actual0602at290 : fitRange 6 0 2 c0602 290 10 = true := by decide +kernel

theorem fitted0602 : Fitted 6 0 2 c0602 := by
  have h : central 6 0 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0602at0 (fit_append (x:=10) (y:=10) actual0602at10 actual0602at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0602at30 actual0602at40) (fit_append (x:=10) (y:=10) actual0602at50 actual0602at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0602at70 actual0602at80) (fit_append (x:=10) (y:=10) actual0602at90 actual0602at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0602at110 actual0602at120) (fit_append (x:=10) (y:=10) actual0602at130 actual0602at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0602at150 (fit_append (x:=10) (y:=10) actual0602at160 actual0602at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0602at180 actual0602at190) (fit_append (x:=10) (y:=10) actual0602at200 actual0602at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0602at220 actual0602at230) (fit_append (x:=10) (y:=10) actual0602at240 actual0602at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0602at260 actual0602at270) (fit_append (x:=10) (y:=10) actual0602at280 actual0602at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0602
