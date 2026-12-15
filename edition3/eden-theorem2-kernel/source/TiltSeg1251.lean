import TiltDB
import TiltImport
import Zone0625
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1251

private noncomputable def pk5004 : Packet EdenMoment.prices 5004 Bundle0625.v4 :=
  witness% EdenMoment.prices 5004 Zone625.valid4 Bundle0625.v4
private theorem check5004 : test 5004 Bundle0625.v4 (EdenMoment.prices 5004) pk5004.result = true := by decide +kernel
theorem ok5004 : Done EdenMoment.prices 5004 := ⟨Bundle0625.v4,pk5004,check5004⟩

private noncomputable def pk5005 : Packet EdenMoment.prices 5005 Bundle0625.v5 :=
  witness% EdenMoment.prices 5005 Zone625.valid5 Bundle0625.v5
private theorem check5005 : test 5005 Bundle0625.v5 (EdenMoment.prices 5005) pk5005.result = true := by decide +kernel
theorem ok5005 : Done EdenMoment.prices 5005 := ⟨Bundle0625.v5,pk5005,check5005⟩

private noncomputable def pk5006 : Packet EdenMoment.prices 5006 Bundle0625.v6 :=
  witness% EdenMoment.prices 5006 Zone625.valid6 Bundle0625.v6
private theorem check5006 : test 5006 Bundle0625.v6 (EdenMoment.prices 5006) pk5006.result = true := by decide +kernel
theorem ok5006 : Done EdenMoment.prices 5006 := ⟨Bundle0625.v6,pk5006,check5006⟩

private noncomputable def pk5007 : Packet EdenMoment.prices 5007 Bundle0625.v7 :=
  witness% EdenMoment.prices 5007 Zone625.valid7 Bundle0625.v7
private theorem check5007 : test 5007 Bundle0625.v7 (EdenMoment.prices 5007) pk5007.result = true := by decide +kernel
theorem ok5007 : Done EdenMoment.prices 5007 := ⟨Bundle0625.v7,pk5007,check5007⟩
theorem ready : Complete prices 5004 5008 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5004) (EdenMoment.single ok5005)) (EdenMoment.merge (EdenMoment.single ok5006) (EdenMoment.single ok5007)))
end TiltSeg1251
#print axioms TiltSeg1251.ready
