import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0831

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0831at0 : fitRange 8 3 1 c0831 0 10 = true := by decide +kernel
theorem actual0831at10 : fitRange 8 3 1 c0831 10 10 = true := by decide +kernel
theorem actual0831at20 : fitRange 8 3 1 c0831 20 10 = true := by decide +kernel
theorem actual0831at30 : fitRange 8 3 1 c0831 30 10 = true := by decide +kernel
theorem actual0831at40 : fitRange 8 3 1 c0831 40 10 = true := by decide +kernel
theorem actual0831at50 : fitRange 8 3 1 c0831 50 10 = true := by decide +kernel
theorem actual0831at60 : fitRange 8 3 1 c0831 60 10 = true := by decide +kernel
theorem actual0831at70 : fitRange 8 3 1 c0831 70 10 = true := by decide +kernel
theorem actual0831at80 : fitRange 8 3 1 c0831 80 10 = true := by decide +kernel
theorem actual0831at90 : fitRange 8 3 1 c0831 90 10 = true := by decide +kernel
theorem actual0831at100 : fitRange 8 3 1 c0831 100 10 = true := by decide +kernel
theorem actual0831at110 : fitRange 8 3 1 c0831 110 10 = true := by decide +kernel
theorem actual0831at120 : fitRange 8 3 1 c0831 120 10 = true := by decide +kernel
theorem actual0831at130 : fitRange 8 3 1 c0831 130 10 = true := by decide +kernel
theorem actual0831at140 : fitRange 8 3 1 c0831 140 10 = true := by decide +kernel
theorem actual0831at150 : fitRange 8 3 1 c0831 150 10 = true := by decide +kernel
theorem actual0831at160 : fitRange 8 3 1 c0831 160 10 = true := by decide +kernel
theorem actual0831at170 : fitRange 8 3 1 c0831 170 10 = true := by decide +kernel
theorem actual0831at180 : fitRange 8 3 1 c0831 180 10 = true := by decide +kernel
theorem actual0831at190 : fitRange 8 3 1 c0831 190 10 = true := by decide +kernel
theorem actual0831at200 : fitRange 8 3 1 c0831 200 10 = true := by decide +kernel
theorem actual0831at210 : fitRange 8 3 1 c0831 210 10 = true := by decide +kernel
theorem actual0831at220 : fitRange 8 3 1 c0831 220 10 = true := by decide +kernel
theorem actual0831at230 : fitRange 8 3 1 c0831 230 10 = true := by decide +kernel
theorem actual0831at240 : fitRange 8 3 1 c0831 240 10 = true := by decide +kernel
theorem actual0831at250 : fitRange 8 3 1 c0831 250 10 = true := by decide +kernel
theorem actual0831at260 : fitRange 8 3 1 c0831 260 10 = true := by decide +kernel
theorem actual0831at270 : fitRange 8 3 1 c0831 270 10 = true := by decide +kernel
theorem actual0831at280 : fitRange 8 3 1 c0831 280 10 = true := by decide +kernel
theorem actual0831at290 : fitRange 8 3 1 c0831 290 10 = true := by decide +kernel
theorem actual0831at300 : fitRange 8 3 1 c0831 300 8 = true := by decide +kernel

theorem fitted0831 : Fitted 8 3 1 c0831 := by
  have h : central 8 3 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0831at0 (fit_append (x:=10) (y:=10) actual0831at10 actual0831at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0831at30 actual0831at40) (fit_append (x:=10) (y:=10) actual0831at50 actual0831at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0831at70 actual0831at80) (fit_append (x:=10) (y:=10) actual0831at90 actual0831at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0831at110 actual0831at120) (fit_append (x:=10) (y:=10) actual0831at130 actual0831at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0831at150 actual0831at160) (fit_append (x:=10) (y:=10) actual0831at170 actual0831at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0831at190 actual0831at200) (fit_append (x:=10) (y:=10) actual0831at210 actual0831at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0831at230 actual0831at240) (fit_append (x:=10) (y:=10) actual0831at250 actual0831at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0831at270 actual0831at280) (fit_append (x:=10) (y:=8) actual0831at290 actual0831at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0831
