import TiltDB
import TiltImport
import Zone0712
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1424

private noncomputable def pk5696 : Packet EdenMoment.prices 5696 Bundle0712.v0 :=
  witness% EdenMoment.prices 5696 Zone712.valid0 Bundle0712.v0
private theorem check5696 : test 5696 Bundle0712.v0 (EdenMoment.prices 5696) pk5696.result = true := by decide +kernel
theorem ok5696 : Done EdenMoment.prices 5696 := ⟨Bundle0712.v0,pk5696,check5696⟩

private noncomputable def pk5697 : Packet EdenMoment.prices 5697 Bundle0712.v1 :=
  witness% EdenMoment.prices 5697 Zone712.valid1 Bundle0712.v1
private theorem check5697 : test 5697 Bundle0712.v1 (EdenMoment.prices 5697) pk5697.result = true := by decide +kernel
theorem ok5697 : Done EdenMoment.prices 5697 := ⟨Bundle0712.v1,pk5697,check5697⟩

private noncomputable def pk5698 : Packet EdenMoment.prices 5698 Bundle0712.v2 :=
  witness% EdenMoment.prices 5698 Zone712.valid2 Bundle0712.v2
private theorem check5698 : test 5698 Bundle0712.v2 (EdenMoment.prices 5698) pk5698.result = true := by decide +kernel
theorem ok5698 : Done EdenMoment.prices 5698 := ⟨Bundle0712.v2,pk5698,check5698⟩

private noncomputable def pk5699 : Packet EdenMoment.prices 5699 Bundle0712.v3 :=
  witness% EdenMoment.prices 5699 Zone712.valid3 Bundle0712.v3
private theorem check5699 : test 5699 Bundle0712.v3 (EdenMoment.prices 5699) pk5699.result = true := by decide +kernel
theorem ok5699 : Done EdenMoment.prices 5699 := ⟨Bundle0712.v3,pk5699,check5699⟩
theorem ready : Complete prices 5696 5700 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5696) (EdenMoment.single ok5697)) (EdenMoment.merge (EdenMoment.single ok5698) (EdenMoment.single ok5699)))
end TiltSeg1424
#print axioms TiltSeg1424.ready
