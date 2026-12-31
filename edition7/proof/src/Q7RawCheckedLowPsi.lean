import Q7RawSeed
import Q7RawSeedLowPsi

namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem seedLowPsi_0 : gridCheck (-2) vLowPsi (psi (total footing)) 0 16 = true := by decide +kernel

theorem seedLowPsi_16 : gridCheck (-2) vLowPsi (psi (total footing)) 16 16 = true := by decide +kernel

theorem seedLowPsi_32 : gridCheck (-2) vLowPsi (psi (total footing)) 32 16 = true := by decide +kernel

theorem seedLowPsi_48 : gridCheck (-2) vLowPsi (psi (total footing)) 48 16 = true := by decide +kernel

theorem seedLowPsi_64 : gridCheck (-2) vLowPsi (psi (total footing)) 64 16 = true := by decide +kernel

theorem seedLowPsi_80 : gridCheck (-2) vLowPsi (psi (total footing)) 80 16 = true := by decide +kernel

theorem seedLowPsi_96 : gridCheck (-2) vLowPsi (psi (total footing)) 96 16 = true := by decide +kernel

theorem seedLowPsi_112 : gridCheck (-2) vLowPsi (psi (total footing)) 112 16 = true := by decide +kernel

theorem seedLowPsi_128 : gridCheck (-2) vLowPsi (psi (total footing)) 128 16 = true := by decide +kernel

theorem seedLowPsi_144 : gridCheck (-2) vLowPsi (psi (total footing)) 144 16 = true := by decide +kernel

theorem seedLowPsi_160 : gridCheck (-2) vLowPsi (psi (total footing)) 160 8 = true := by decide +kernel

theorem seedLowPsi : Seed (-2) vLowPsi (psi (total footing)) :=
  grid_done (n:=168) (grid_append (x:=80) (y:=88) (grid_append (x:=32) (y:=48) (grid_append (x:=16) (y:=16) seedLowPsi_0 seedLowPsi_16) (grid_append (x:=16) (y:=32) seedLowPsi_32 (grid_append (x:=16) (y:=16) seedLowPsi_48 seedLowPsi_64))) (grid_append (x:=48) (y:=40) (grid_append (x:=16) (y:=32) seedLowPsi_80 (grid_append (x:=16) (y:=16) seedLowPsi_96 seedLowPsi_112)) (grid_append (x:=16) (y:=24) seedLowPsi_128 (grid_append (x:=16) (y:=8) seedLowPsi_144 seedLowPsi_160)))) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.seedLowPsi
