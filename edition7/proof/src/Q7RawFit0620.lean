import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0620

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0620at0 : fitRange 6 2 0 c0620 0 10 = true := by decide +kernel
theorem actual0620at10 : fitRange 6 2 0 c0620 10 10 = true := by decide +kernel
theorem actual0620at20 : fitRange 6 2 0 c0620 20 10 = true := by decide +kernel
theorem actual0620at30 : fitRange 6 2 0 c0620 30 10 = true := by decide +kernel
theorem actual0620at40 : fitRange 6 2 0 c0620 40 10 = true := by decide +kernel
theorem actual0620at50 : fitRange 6 2 0 c0620 50 10 = true := by decide +kernel
theorem actual0620at60 : fitRange 6 2 0 c0620 60 10 = true := by decide +kernel
theorem actual0620at70 : fitRange 6 2 0 c0620 70 10 = true := by decide +kernel
theorem actual0620at80 : fitRange 6 2 0 c0620 80 10 = true := by decide +kernel
theorem actual0620at90 : fitRange 6 2 0 c0620 90 10 = true := by decide +kernel
theorem actual0620at100 : fitRange 6 2 0 c0620 100 10 = true := by decide +kernel
theorem actual0620at110 : fitRange 6 2 0 c0620 110 10 = true := by decide +kernel
theorem actual0620at120 : fitRange 6 2 0 c0620 120 10 = true := by decide +kernel
theorem actual0620at130 : fitRange 6 2 0 c0620 130 10 = true := by decide +kernel
theorem actual0620at140 : fitRange 6 2 0 c0620 140 10 = true := by decide +kernel
theorem actual0620at150 : fitRange 6 2 0 c0620 150 10 = true := by decide +kernel
theorem actual0620at160 : fitRange 6 2 0 c0620 160 10 = true := by decide +kernel
theorem actual0620at170 : fitRange 6 2 0 c0620 170 10 = true := by decide +kernel
theorem actual0620at180 : fitRange 6 2 0 c0620 180 10 = true := by decide +kernel
theorem actual0620at190 : fitRange 6 2 0 c0620 190 10 = true := by decide +kernel
theorem actual0620at200 : fitRange 6 2 0 c0620 200 10 = true := by decide +kernel
theorem actual0620at210 : fitRange 6 2 0 c0620 210 10 = true := by decide +kernel
theorem actual0620at220 : fitRange 6 2 0 c0620 220 10 = true := by decide +kernel
theorem actual0620at230 : fitRange 6 2 0 c0620 230 10 = true := by decide +kernel
theorem actual0620at240 : fitRange 6 2 0 c0620 240 10 = true := by decide +kernel
theorem actual0620at250 : fitRange 6 2 0 c0620 250 10 = true := by decide +kernel
theorem actual0620at260 : fitRange 6 2 0 c0620 260 10 = true := by decide +kernel
theorem actual0620at270 : fitRange 6 2 0 c0620 270 10 = true := by decide +kernel
theorem actual0620at280 : fitRange 6 2 0 c0620 280 10 = true := by decide +kernel
theorem actual0620at290 : fitRange 6 2 0 c0620 290 10 = true := by decide +kernel

theorem fitted0620 : Fitted 6 2 0 c0620 := by
  have h : central 6 2 0 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=150) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0620at0 (fit_append (x:=10) (y:=10) actual0620at10 actual0620at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0620at30 actual0620at40) (fit_append (x:=10) (y:=10) actual0620at50 actual0620at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0620at70 actual0620at80) (fit_append (x:=10) (y:=10) actual0620at90 actual0620at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0620at110 actual0620at120) (fit_append (x:=10) (y:=10) actual0620at130 actual0620at140)))) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0620at150 (fit_append (x:=10) (y:=10) actual0620at160 actual0620at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0620at180 actual0620at190) (fit_append (x:=10) (y:=10) actual0620at200 actual0620at210))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0620at220 actual0620at230) (fit_append (x:=10) (y:=10) actual0620at240 actual0620at250)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0620at260 actual0620at270) (fit_append (x:=10) (y:=10) actual0620at280 actual0620at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0620
