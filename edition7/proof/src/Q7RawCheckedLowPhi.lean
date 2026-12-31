import Q7RawSeed
import Q7RawSeedLowPhi

namespace EdenQuad.Raw
open Paid
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 24000000
set_option exponentiation.threshold 350000

theorem seedLowPhi_0 : gridCheck (-17) vLowPhi (phi (total footing)) 0 16 = true := by decide +kernel

theorem seedLowPhi_16 : gridCheck (-17) vLowPhi (phi (total footing)) 16 16 = true := by decide +kernel

theorem seedLowPhi_32 : gridCheck (-17) vLowPhi (phi (total footing)) 32 16 = true := by decide +kernel

theorem seedLowPhi_48 : gridCheck (-17) vLowPhi (phi (total footing)) 48 16 = true := by decide +kernel

theorem seedLowPhi_64 : gridCheck (-17) vLowPhi (phi (total footing)) 64 16 = true := by decide +kernel

theorem seedLowPhi_80 : gridCheck (-17) vLowPhi (phi (total footing)) 80 16 = true := by decide +kernel

theorem seedLowPhi_96 : gridCheck (-17) vLowPhi (phi (total footing)) 96 16 = true := by decide +kernel

theorem seedLowPhi_112 : gridCheck (-17) vLowPhi (phi (total footing)) 112 16 = true := by decide +kernel

theorem seedLowPhi_128 : gridCheck (-17) vLowPhi (phi (total footing)) 128 16 = true := by decide +kernel

theorem seedLowPhi_144 : gridCheck (-17) vLowPhi (phi (total footing)) 144 16 = true := by decide +kernel

theorem seedLowPhi_160 : gridCheck (-17) vLowPhi (phi (total footing)) 160 16 = true := by decide +kernel

theorem seedLowPhi_176 : gridCheck (-17) vLowPhi (phi (total footing)) 176 16 = true := by decide +kernel

theorem seedLowPhi_192 : gridCheck (-17) vLowPhi (phi (total footing)) 192 16 = true := by decide +kernel

theorem seedLowPhi_208 : gridCheck (-17) vLowPhi (phi (total footing)) 208 16 = true := by decide +kernel

theorem seedLowPhi_224 : gridCheck (-17) vLowPhi (phi (total footing)) 224 4 = true := by decide +kernel

theorem seedLowPhi : Seed (-17) vLowPhi (phi (total footing)) :=
  grid_done (n:=228) (grid_append (x:=112) (y:=116) (grid_append (x:=48) (y:=64) (grid_append (x:=16) (y:=32) seedLowPhi_0 (grid_append (x:=16) (y:=16) seedLowPhi_16 seedLowPhi_32)) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) seedLowPhi_48 seedLowPhi_64) (grid_append (x:=16) (y:=16) seedLowPhi_80 seedLowPhi_96))) (grid_append (x:=64) (y:=52) (grid_append (x:=32) (y:=32) (grid_append (x:=16) (y:=16) seedLowPhi_112 seedLowPhi_128) (grid_append (x:=16) (y:=16) seedLowPhi_144 seedLowPhi_160)) (grid_append (x:=32) (y:=20) (grid_append (x:=16) (y:=16) seedLowPhi_176 seedLowPhi_192) (grid_append (x:=16) (y:=4) seedLowPhi_208 seedLowPhi_224)))) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.seedLowPhi
