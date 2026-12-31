import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0623

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0623at0 : fitRange 6 2 3 c0623 0 10 = true := by decide +kernel
theorem actual0623at10 : fitRange 6 2 3 c0623 10 10 = true := by decide +kernel
theorem actual0623at20 : fitRange 6 2 3 c0623 20 10 = true := by decide +kernel
theorem actual0623at30 : fitRange 6 2 3 c0623 30 10 = true := by decide +kernel
theorem actual0623at40 : fitRange 6 2 3 c0623 40 10 = true := by decide +kernel
theorem actual0623at50 : fitRange 6 2 3 c0623 50 10 = true := by decide +kernel
theorem actual0623at60 : fitRange 6 2 3 c0623 60 10 = true := by decide +kernel
theorem actual0623at70 : fitRange 6 2 3 c0623 70 10 = true := by decide +kernel
theorem actual0623at80 : fitRange 6 2 3 c0623 80 10 = true := by decide +kernel
theorem actual0623at90 : fitRange 6 2 3 c0623 90 10 = true := by decide +kernel
theorem actual0623at100 : fitRange 6 2 3 c0623 100 10 = true := by decide +kernel
theorem actual0623at110 : fitRange 6 2 3 c0623 110 10 = true := by decide +kernel
theorem actual0623at120 : fitRange 6 2 3 c0623 120 10 = true := by decide +kernel
theorem actual0623at130 : fitRange 6 2 3 c0623 130 10 = true := by decide +kernel
theorem actual0623at140 : fitRange 6 2 3 c0623 140 10 = true := by decide +kernel
theorem actual0623at150 : fitRange 6 2 3 c0623 150 10 = true := by decide +kernel
theorem actual0623at160 : fitRange 6 2 3 c0623 160 10 = true := by decide +kernel
theorem actual0623at170 : fitRange 6 2 3 c0623 170 10 = true := by decide +kernel
theorem actual0623at180 : fitRange 6 2 3 c0623 180 10 = true := by decide +kernel
theorem actual0623at190 : fitRange 6 2 3 c0623 190 10 = true := by decide +kernel
theorem actual0623at200 : fitRange 6 2 3 c0623 200 10 = true := by decide +kernel
theorem actual0623at210 : fitRange 6 2 3 c0623 210 10 = true := by decide +kernel
theorem actual0623at220 : fitRange 6 2 3 c0623 220 10 = true := by decide +kernel
theorem actual0623at230 : fitRange 6 2 3 c0623 230 10 = true := by decide +kernel
theorem actual0623at240 : fitRange 6 2 3 c0623 240 10 = true := by decide +kernel
theorem actual0623at250 : fitRange 6 2 3 c0623 250 10 = true := by decide +kernel
theorem actual0623at260 : fitRange 6 2 3 c0623 260 10 = true := by decide +kernel
theorem actual0623at270 : fitRange 6 2 3 c0623 270 10 = true := by decide +kernel
theorem actual0623at280 : fitRange 6 2 3 c0623 280 10 = true := by decide +kernel
theorem actual0623at290 : fitRange 6 2 3 c0623 290 10 = true := by decide +kernel

theorem fitted0623 : Fitted 6 2 3 c0623 := by
  have h : central 6 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0623at0 (fit_append (x:=10) (y:=10) actual0623at10 actual0623at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0623at30 actual0623at40) (fit_append (x:=10) (y:=10) actual0623at50 actual0623at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0623at70 actual0623at80) (fit_append (x:=10) (y:=10) actual0623at90 actual0623at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0623at110 actual0623at120) (fit_append (x:=10) (y:=10) actual0623at130 actual0623at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0623at150 (fit_append (x:=10) (y:=10) actual0623at160 actual0623at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0623at180 actual0623at190) (fit_append (x:=10) (y:=10) actual0623at200 actual0623at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0623at220 actual0623at230) (fit_append (x:=10) (y:=10) actual0623at240 actual0623at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0623at260 actual0623at270) (fit_append (x:=10) (y:=10) actual0623at280 actual0623at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0623
