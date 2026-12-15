import TiltDB
import TiltImport
import Zone0706
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1412

private noncomputable def pk5648 : Packet EdenMoment.prices 5648 Bundle0706.v0 :=
  witness% EdenMoment.prices 5648 Zone706.valid0 Bundle0706.v0
private theorem check5648 : test 5648 Bundle0706.v0 (EdenMoment.prices 5648) pk5648.result = true := by decide +kernel
theorem ok5648 : Done EdenMoment.prices 5648 := ⟨Bundle0706.v0,pk5648,check5648⟩

private noncomputable def pk5649 : Packet EdenMoment.prices 5649 Bundle0706.v1 :=
  witness% EdenMoment.prices 5649 Zone706.valid1 Bundle0706.v1
private theorem check5649 : test 5649 Bundle0706.v1 (EdenMoment.prices 5649) pk5649.result = true := by decide +kernel
theorem ok5649 : Done EdenMoment.prices 5649 := ⟨Bundle0706.v1,pk5649,check5649⟩

private noncomputable def pk5650 : Packet EdenMoment.prices 5650 Bundle0706.v2 :=
  witness% EdenMoment.prices 5650 Zone706.valid2 Bundle0706.v2
private theorem check5650 : test 5650 Bundle0706.v2 (EdenMoment.prices 5650) pk5650.result = true := by decide +kernel
theorem ok5650 : Done EdenMoment.prices 5650 := ⟨Bundle0706.v2,pk5650,check5650⟩

private noncomputable def pk5651 : Packet EdenMoment.prices 5651 Bundle0706.v3 :=
  witness% EdenMoment.prices 5651 Zone706.valid3 Bundle0706.v3
private theorem check5651 : test 5651 Bundle0706.v3 (EdenMoment.prices 5651) pk5651.result = true := by decide +kernel
theorem ok5651 : Done EdenMoment.prices 5651 := ⟨Bundle0706.v3,pk5651,check5651⟩
theorem ready : Complete prices 5648 5652 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5648) (EdenMoment.single ok5649)) (EdenMoment.merge (EdenMoment.single ok5650) (EdenMoment.single ok5651)))
end TiltSeg1412
#print axioms TiltSeg1412.ready
