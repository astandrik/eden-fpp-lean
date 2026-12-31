import Q7RawSeed
import Q7RawSeedHighPsi

namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem seedHighPsi_0 : gridCheck (-2) vHighPsi (psi (total basis)) 0 8 = true := by decide +kernel

theorem seedHighPsi_8 : gridCheck (-2) vHighPsi (psi (total basis)) 8 8 = true := by decide +kernel

theorem seedHighPsi_16 : gridCheck (-2) vHighPsi (psi (total basis)) 16 8 = true := by decide +kernel

theorem seedHighPsi_24 : gridCheck (-2) vHighPsi (psi (total basis)) 24 8 = true := by decide +kernel

theorem seedHighPsi_32 : gridCheck (-2) vHighPsi (psi (total basis)) 32 8 = true := by decide +kernel

theorem seedHighPsi_40 : gridCheck (-2) vHighPsi (psi (total basis)) 40 8 = true := by decide +kernel

theorem seedHighPsi_48 : gridCheck (-2) vHighPsi (psi (total basis)) 48 8 = true := by decide +kernel

theorem seedHighPsi_56 : gridCheck (-2) vHighPsi (psi (total basis)) 56 8 = true := by decide +kernel

theorem seedHighPsi_64 : gridCheck (-2) vHighPsi (psi (total basis)) 64 8 = true := by decide +kernel

theorem seedHighPsi_72 : gridCheck (-2) vHighPsi (psi (total basis)) 72 8 = true := by decide +kernel

theorem seedHighPsi_80 : gridCheck (-2) vHighPsi (psi (total basis)) 80 8 = true := by decide +kernel

theorem seedHighPsi_88 : gridCheck (-2) vHighPsi (psi (total basis)) 88 8 = true := by decide +kernel

theorem seedHighPsi_96 : gridCheck (-2) vHighPsi (psi (total basis)) 96 8 = true := by decide +kernel

theorem seedHighPsi_104 : gridCheck (-2) vHighPsi (psi (total basis)) 104 8 = true := by decide +kernel

theorem seedHighPsi_112 : gridCheck (-2) vHighPsi (psi (total basis)) 112 8 = true := by decide +kernel

theorem seedHighPsi_120 : gridCheck (-2) vHighPsi (psi (total basis)) 120 8 = true := by decide +kernel

theorem seedHighPsi_128 : gridCheck (-2) vHighPsi (psi (total basis)) 128 8 = true := by decide +kernel

theorem seedHighPsi_136 : gridCheck (-2) vHighPsi (psi (total basis)) 136 8 = true := by decide +kernel

theorem seedHighPsi_144 : gridCheck (-2) vHighPsi (psi (total basis)) 144 8 = true := by decide +kernel

theorem seedHighPsi_152 : gridCheck (-2) vHighPsi (psi (total basis)) 152 8 = true := by decide +kernel

theorem seedHighPsi_160 : gridCheck (-2) vHighPsi (psi (total basis)) 160 8 = true := by decide +kernel

theorem seedHighPsi : Seed (-2) vHighPsi (psi (total basis)) :=
  grid_done (n:=168) (grid_append (x:=80) (y:=88) (grid_append (x:=40) (y:=40) (grid_append (x:=16) (y:=24) (grid_append (x:=8) (y:=8) seedHighPsi_0 seedHighPsi_8) (grid_append (x:=8) (y:=16) seedHighPsi_16 (grid_append (x:=8) (y:=8) seedHighPsi_24 seedHighPsi_32))) (grid_append (x:=16) (y:=24) (grid_append (x:=8) (y:=8) seedHighPsi_40 seedHighPsi_48) (grid_append (x:=8) (y:=16) seedHighPsi_56 (grid_append (x:=8) (y:=8) seedHighPsi_64 seedHighPsi_72)))) (grid_append (x:=40) (y:=48) (grid_append (x:=16) (y:=24) (grid_append (x:=8) (y:=8) seedHighPsi_80 seedHighPsi_88) (grid_append (x:=8) (y:=16) seedHighPsi_96 (grid_append (x:=8) (y:=8) seedHighPsi_104 seedHighPsi_112))) (grid_append (x:=24) (y:=24) (grid_append (x:=8) (y:=16) seedHighPsi_120 (grid_append (x:=8) (y:=8) seedHighPsi_128 seedHighPsi_136)) (grid_append (x:=8) (y:=16) seedHighPsi_144 (grid_append (x:=8) (y:=8) seedHighPsi_152 seedHighPsi_160))))) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.seedHighPsi
