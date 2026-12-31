import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0711

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0711at0 : fitRange 7 1 1 c0711 0 10 = true := by decide +kernel
theorem actual0711at10 : fitRange 7 1 1 c0711 10 10 = true := by decide +kernel
theorem actual0711at20 : fitRange 7 1 1 c0711 20 10 = true := by decide +kernel
theorem actual0711at30 : fitRange 7 1 1 c0711 30 10 = true := by decide +kernel
theorem actual0711at40 : fitRange 7 1 1 c0711 40 10 = true := by decide +kernel
theorem actual0711at50 : fitRange 7 1 1 c0711 50 10 = true := by decide +kernel
theorem actual0711at60 : fitRange 7 1 1 c0711 60 10 = true := by decide +kernel
theorem actual0711at70 : fitRange 7 1 1 c0711 70 10 = true := by decide +kernel
theorem actual0711at80 : fitRange 7 1 1 c0711 80 10 = true := by decide +kernel
theorem actual0711at90 : fitRange 7 1 1 c0711 90 10 = true := by decide +kernel
theorem actual0711at100 : fitRange 7 1 1 c0711 100 10 = true := by decide +kernel
theorem actual0711at110 : fitRange 7 1 1 c0711 110 10 = true := by decide +kernel
theorem actual0711at120 : fitRange 7 1 1 c0711 120 10 = true := by decide +kernel
theorem actual0711at130 : fitRange 7 1 1 c0711 130 10 = true := by decide +kernel
theorem actual0711at140 : fitRange 7 1 1 c0711 140 10 = true := by decide +kernel
theorem actual0711at150 : fitRange 7 1 1 c0711 150 10 = true := by decide +kernel
theorem actual0711at160 : fitRange 7 1 1 c0711 160 10 = true := by decide +kernel
theorem actual0711at170 : fitRange 7 1 1 c0711 170 10 = true := by decide +kernel
theorem actual0711at180 : fitRange 7 1 1 c0711 180 10 = true := by decide +kernel
theorem actual0711at190 : fitRange 7 1 1 c0711 190 10 = true := by decide +kernel
theorem actual0711at200 : fitRange 7 1 1 c0711 200 10 = true := by decide +kernel
theorem actual0711at210 : fitRange 7 1 1 c0711 210 10 = true := by decide +kernel
theorem actual0711at220 : fitRange 7 1 1 c0711 220 10 = true := by decide +kernel
theorem actual0711at230 : fitRange 7 1 1 c0711 230 10 = true := by decide +kernel
theorem actual0711at240 : fitRange 7 1 1 c0711 240 10 = true := by decide +kernel
theorem actual0711at250 : fitRange 7 1 1 c0711 250 10 = true := by decide +kernel
theorem actual0711at260 : fitRange 7 1 1 c0711 260 10 = true := by decide +kernel
theorem actual0711at270 : fitRange 7 1 1 c0711 270 10 = true := by decide +kernel
theorem actual0711at280 : fitRange 7 1 1 c0711 280 10 = true := by decide +kernel
theorem actual0711at290 : fitRange 7 1 1 c0711 290 10 = true := by decide +kernel
theorem actual0711at300 : fitRange 7 1 1 c0711 300 4 = true := by decide +kernel

theorem fitted0711 : Fitted 7 1 1 c0711 := by
  have h : central 7 1 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=154) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0711at0 (fit_append (x:=10) (y:=10) actual0711at10 actual0711at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0711at30 actual0711at40) (fit_append (x:=10) (y:=10) actual0711at50 actual0711at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0711at70 actual0711at80) (fit_append (x:=10) (y:=10) actual0711at90 actual0711at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0711at110 actual0711at120) (fit_append (x:=10) (y:=10) actual0711at130 actual0711at140)))) (fit_append (x:=80) (y:=74) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0711at150 actual0711at160) (fit_append (x:=10) (y:=10) actual0711at170 actual0711at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0711at190 actual0711at200) (fit_append (x:=10) (y:=10) actual0711at210 actual0711at220))) (fit_append (x:=40) (y:=34) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0711at230 actual0711at240) (fit_append (x:=10) (y:=10) actual0711at250 actual0711at260)) (fit_append (x:=20) (y:=14) (fit_append (x:=10) (y:=10) actual0711at270 actual0711at280) (fit_append (x:=10) (y:=4) actual0711at290 actual0711at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0711
