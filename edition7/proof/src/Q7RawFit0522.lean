import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0522

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0522at0 : fitRange 5 2 2 c0522 0 10 = true := by decide +kernel
theorem actual0522at10 : fitRange 5 2 2 c0522 10 10 = true := by decide +kernel
theorem actual0522at20 : fitRange 5 2 2 c0522 20 10 = true := by decide +kernel
theorem actual0522at30 : fitRange 5 2 2 c0522 30 10 = true := by decide +kernel
theorem actual0522at40 : fitRange 5 2 2 c0522 40 10 = true := by decide +kernel
theorem actual0522at50 : fitRange 5 2 2 c0522 50 10 = true := by decide +kernel
theorem actual0522at60 : fitRange 5 2 2 c0522 60 10 = true := by decide +kernel
theorem actual0522at70 : fitRange 5 2 2 c0522 70 10 = true := by decide +kernel
theorem actual0522at80 : fitRange 5 2 2 c0522 80 10 = true := by decide +kernel
theorem actual0522at90 : fitRange 5 2 2 c0522 90 10 = true := by decide +kernel
theorem actual0522at100 : fitRange 5 2 2 c0522 100 10 = true := by decide +kernel
theorem actual0522at110 : fitRange 5 2 2 c0522 110 10 = true := by decide +kernel
theorem actual0522at120 : fitRange 5 2 2 c0522 120 10 = true := by decide +kernel
theorem actual0522at130 : fitRange 5 2 2 c0522 130 10 = true := by decide +kernel
theorem actual0522at140 : fitRange 5 2 2 c0522 140 10 = true := by decide +kernel
theorem actual0522at150 : fitRange 5 2 2 c0522 150 10 = true := by decide +kernel
theorem actual0522at160 : fitRange 5 2 2 c0522 160 10 = true := by decide +kernel
theorem actual0522at170 : fitRange 5 2 2 c0522 170 10 = true := by decide +kernel
theorem actual0522at180 : fitRange 5 2 2 c0522 180 10 = true := by decide +kernel
theorem actual0522at190 : fitRange 5 2 2 c0522 190 10 = true := by decide +kernel
theorem actual0522at200 : fitRange 5 2 2 c0522 200 10 = true := by decide +kernel
theorem actual0522at210 : fitRange 5 2 2 c0522 210 10 = true := by decide +kernel
theorem actual0522at220 : fitRange 5 2 2 c0522 220 10 = true := by decide +kernel
theorem actual0522at230 : fitRange 5 2 2 c0522 230 10 = true := by decide +kernel
theorem actual0522at240 : fitRange 5 2 2 c0522 240 10 = true := by decide +kernel
theorem actual0522at250 : fitRange 5 2 2 c0522 250 10 = true := by decide +kernel
theorem actual0522at260 : fitRange 5 2 2 c0522 260 10 = true := by decide +kernel
theorem actual0522at270 : fitRange 5 2 2 c0522 270 10 = true := by decide +kernel
theorem actual0522at280 : fitRange 5 2 2 c0522 280 10 = true := by decide +kernel
theorem actual0522at290 : fitRange 5 2 2 c0522 290 6 = true := by decide +kernel

theorem fitted0522 : Fitted 5 2 2 c0522 := by
  have h : central 5 2 2 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=146) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0522at0 (fit_append (x:=10) (y:=10) actual0522at10 actual0522at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0522at30 actual0522at40) (fit_append (x:=10) (y:=10) actual0522at50 actual0522at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0522at70 actual0522at80) (fit_append (x:=10) (y:=10) actual0522at90 actual0522at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0522at110 actual0522at120) (fit_append (x:=10) (y:=10) actual0522at130 actual0522at140)))) (fit_append (x:=70) (y:=76) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0522at150 (fit_append (x:=10) (y:=10) actual0522at160 actual0522at170)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0522at180 actual0522at190) (fit_append (x:=10) (y:=10) actual0522at200 actual0522at210))) (fit_append (x:=40) (y:=36) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0522at220 actual0522at230) (fit_append (x:=10) (y:=10) actual0522at240 actual0522at250)) (fit_append (x:=20) (y:=16) (fit_append (x:=10) (y:=10) actual0522at260 actual0522at270) (fit_append (x:=10) (y:=6) actual0522at280 actual0522at290))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0522
