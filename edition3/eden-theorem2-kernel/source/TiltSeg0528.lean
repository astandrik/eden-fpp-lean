import TiltDB
import TiltImport
import Zone0264
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0528

private noncomputable def pk2112 : Packet EdenMoment.prices 2112 Bundle0264.v0 :=
  witness% EdenMoment.prices 2112 Zone264.valid0 Bundle0264.v0
private theorem check2112 : test 2112 Bundle0264.v0 (EdenMoment.prices 2112) pk2112.result = true := by decide +kernel
theorem ok2112 : Done EdenMoment.prices 2112 := ⟨Bundle0264.v0,pk2112,check2112⟩

private noncomputable def pk2113 : Packet EdenMoment.prices 2113 Bundle0264.v1 :=
  witness% EdenMoment.prices 2113 Zone264.valid1 Bundle0264.v1
private theorem check2113 : test 2113 Bundle0264.v1 (EdenMoment.prices 2113) pk2113.result = true := by decide +kernel
theorem ok2113 : Done EdenMoment.prices 2113 := ⟨Bundle0264.v1,pk2113,check2113⟩

private noncomputable def pk2114 : Packet EdenMoment.prices 2114 Bundle0264.v2 :=
  witness% EdenMoment.prices 2114 Zone264.valid2 Bundle0264.v2
private theorem check2114 : test 2114 Bundle0264.v2 (EdenMoment.prices 2114) pk2114.result = true := by decide +kernel
theorem ok2114 : Done EdenMoment.prices 2114 := ⟨Bundle0264.v2,pk2114,check2114⟩

private noncomputable def pk2115 : Packet EdenMoment.prices 2115 Bundle0264.v3 :=
  witness% EdenMoment.prices 2115 Zone264.valid3 Bundle0264.v3
private theorem check2115 : test 2115 Bundle0264.v3 (EdenMoment.prices 2115) pk2115.result = true := by decide +kernel
theorem ok2115 : Done EdenMoment.prices 2115 := ⟨Bundle0264.v3,pk2115,check2115⟩
theorem ready : Complete prices 2112 2116 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2112) (EdenMoment.single ok2113)) (EdenMoment.merge (EdenMoment.single ok2114) (EdenMoment.single ok2115)))
end TiltSeg0528
#print axioms TiltSeg0528.ready
