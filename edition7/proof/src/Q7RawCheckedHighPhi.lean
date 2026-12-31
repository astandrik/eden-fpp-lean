import Q7RawSeed
import Q7RawSeedHighPhi

namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem seedHighPhi_0 : gridCheck (-2) vHighPhi (phi (total basis)) 0 8 = true := by decide +kernel

theorem seedHighPhi_8 : gridCheck (-2) vHighPhi (phi (total basis)) 8 8 = true := by decide +kernel

theorem seedHighPhi_16 : gridCheck (-2) vHighPhi (phi (total basis)) 16 8 = true := by decide +kernel

theorem seedHighPhi_24 : gridCheck (-2) vHighPhi (phi (total basis)) 24 8 = true := by decide +kernel

theorem seedHighPhi_32 : gridCheck (-2) vHighPhi (phi (total basis)) 32 8 = true := by decide +kernel

theorem seedHighPhi_40 : gridCheck (-2) vHighPhi (phi (total basis)) 40 8 = true := by decide +kernel

theorem seedHighPhi_48 : gridCheck (-2) vHighPhi (phi (total basis)) 48 8 = true := by decide +kernel

theorem seedHighPhi_56 : gridCheck (-2) vHighPhi (phi (total basis)) 56 8 = true := by decide +kernel

theorem seedHighPhi_64 : gridCheck (-2) vHighPhi (phi (total basis)) 64 8 = true := by decide +kernel

theorem seedHighPhi_72 : gridCheck (-2) vHighPhi (phi (total basis)) 72 8 = true := by decide +kernel

theorem seedHighPhi_80 : gridCheck (-2) vHighPhi (phi (total basis)) 80 8 = true := by decide +kernel

theorem seedHighPhi_88 : gridCheck (-2) vHighPhi (phi (total basis)) 88 8 = true := by decide +kernel

theorem seedHighPhi_96 : gridCheck (-2) vHighPhi (phi (total basis)) 96 8 = true := by decide +kernel

theorem seedHighPhi_104 : gridCheck (-2) vHighPhi (phi (total basis)) 104 8 = true := by decide +kernel

theorem seedHighPhi_112 : gridCheck (-2) vHighPhi (phi (total basis)) 112 8 = true := by decide +kernel

theorem seedHighPhi_120 : gridCheck (-2) vHighPhi (phi (total basis)) 120 8 = true := by decide +kernel

theorem seedHighPhi_128 : gridCheck (-2) vHighPhi (phi (total basis)) 128 8 = true := by decide +kernel

theorem seedHighPhi_136 : gridCheck (-2) vHighPhi (phi (total basis)) 136 8 = true := by decide +kernel

theorem seedHighPhi_144 : gridCheck (-2) vHighPhi (phi (total basis)) 144 8 = true := by decide +kernel

theorem seedHighPhi_152 : gridCheck (-2) vHighPhi (phi (total basis)) 152 8 = true := by decide +kernel

theorem seedHighPhi_160 : gridCheck (-2) vHighPhi (phi (total basis)) 160 8 = true := by decide +kernel

theorem seedHighPhi : Seed (-2) vHighPhi (phi (total basis)) :=
  grid_done (n:=168) (grid_append (x:=80) (y:=88) (grid_append (x:=40) (y:=40) (grid_append (x:=16) (y:=24) (grid_append (x:=8) (y:=8) seedHighPhi_0 seedHighPhi_8) (grid_append (x:=8) (y:=16) seedHighPhi_16 (grid_append (x:=8) (y:=8) seedHighPhi_24 seedHighPhi_32))) (grid_append (x:=16) (y:=24) (grid_append (x:=8) (y:=8) seedHighPhi_40 seedHighPhi_48) (grid_append (x:=8) (y:=16) seedHighPhi_56 (grid_append (x:=8) (y:=8) seedHighPhi_64 seedHighPhi_72)))) (grid_append (x:=40) (y:=48) (grid_append (x:=16) (y:=24) (grid_append (x:=8) (y:=8) seedHighPhi_80 seedHighPhi_88) (grid_append (x:=8) (y:=16) seedHighPhi_96 (grid_append (x:=8) (y:=8) seedHighPhi_104 seedHighPhi_112))) (grid_append (x:=24) (y:=24) (grid_append (x:=8) (y:=16) seedHighPhi_120 (grid_append (x:=8) (y:=8) seedHighPhi_128 seedHighPhi_136)) (grid_append (x:=8) (y:=16) seedHighPhi_144 (grid_append (x:=8) (y:=8) seedHighPhi_152 seedHighPhi_160))))) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.seedHighPhi
