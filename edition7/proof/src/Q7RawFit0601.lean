import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0601

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0601at0 : fitRange 6 0 1 c0601 0 10 = true := by decide +kernel
theorem actual0601at10 : fitRange 6 0 1 c0601 10 10 = true := by decide +kernel
theorem actual0601at20 : fitRange 6 0 1 c0601 20 10 = true := by decide +kernel
theorem actual0601at30 : fitRange 6 0 1 c0601 30 10 = true := by decide +kernel
theorem actual0601at40 : fitRange 6 0 1 c0601 40 10 = true := by decide +kernel
theorem actual0601at50 : fitRange 6 0 1 c0601 50 10 = true := by decide +kernel
theorem actual0601at60 : fitRange 6 0 1 c0601 60 10 = true := by decide +kernel
theorem actual0601at70 : fitRange 6 0 1 c0601 70 10 = true := by decide +kernel
theorem actual0601at80 : fitRange 6 0 1 c0601 80 10 = true := by decide +kernel
theorem actual0601at90 : fitRange 6 0 1 c0601 90 10 = true := by decide +kernel
theorem actual0601at100 : fitRange 6 0 1 c0601 100 10 = true := by decide +kernel
theorem actual0601at110 : fitRange 6 0 1 c0601 110 10 = true := by decide +kernel
theorem actual0601at120 : fitRange 6 0 1 c0601 120 10 = true := by decide +kernel
theorem actual0601at130 : fitRange 6 0 1 c0601 130 10 = true := by decide +kernel
theorem actual0601at140 : fitRange 6 0 1 c0601 140 10 = true := by decide +kernel
theorem actual0601at150 : fitRange 6 0 1 c0601 150 10 = true := by decide +kernel
theorem actual0601at160 : fitRange 6 0 1 c0601 160 10 = true := by decide +kernel
theorem actual0601at170 : fitRange 6 0 1 c0601 170 10 = true := by decide +kernel
theorem actual0601at180 : fitRange 6 0 1 c0601 180 10 = true := by decide +kernel
theorem actual0601at190 : fitRange 6 0 1 c0601 190 10 = true := by decide +kernel
theorem actual0601at200 : fitRange 6 0 1 c0601 200 10 = true := by decide +kernel
theorem actual0601at210 : fitRange 6 0 1 c0601 210 10 = true := by decide +kernel
theorem actual0601at220 : fitRange 6 0 1 c0601 220 10 = true := by decide +kernel
theorem actual0601at230 : fitRange 6 0 1 c0601 230 10 = true := by decide +kernel
theorem actual0601at240 : fitRange 6 0 1 c0601 240 10 = true := by decide +kernel
theorem actual0601at250 : fitRange 6 0 1 c0601 250 10 = true := by decide +kernel
theorem actual0601at260 : fitRange 6 0 1 c0601 260 10 = true := by decide +kernel
theorem actual0601at270 : fitRange 6 0 1 c0601 270 10 = true := by decide +kernel
theorem actual0601at280 : fitRange 6 0 1 c0601 280 10 = true := by decide +kernel
theorem actual0601at290 : fitRange 6 0 1 c0601 290 10 = true := by decide +kernel

theorem fitted0601 : Fitted 6 0 1 c0601 := by
  have h : central 6 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0601at0 (fit_append (x:=10) (y:=10) actual0601at10 actual0601at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0601at30 actual0601at40) (fit_append (x:=10) (y:=10) actual0601at50 actual0601at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0601at70 actual0601at80) (fit_append (x:=10) (y:=10) actual0601at90 actual0601at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0601at110 actual0601at120) (fit_append (x:=10) (y:=10) actual0601at130 actual0601at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0601at150 (fit_append (x:=10) (y:=10) actual0601at160 actual0601at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0601at180 actual0601at190) (fit_append (x:=10) (y:=10) actual0601at200 actual0601at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0601at220 actual0601at230) (fit_append (x:=10) (y:=10) actual0601at240 actual0601at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0601at260 actual0601at270) (fit_append (x:=10) (y:=10) actual0601at280 actual0601at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0601
