import TiltDB
import TiltImport
import Zone0629
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1258

private noncomputable def pk5032 : Packet EdenMoment.prices 5032 Bundle0629.v0 :=
  witness% EdenMoment.prices 5032 Zone629.valid0 Bundle0629.v0
private theorem check5032 : test 5032 Bundle0629.v0 (EdenMoment.prices 5032) pk5032.result = true := by decide +kernel
theorem ok5032 : Done EdenMoment.prices 5032 := ⟨Bundle0629.v0,pk5032,check5032⟩

private noncomputable def pk5033 : Packet EdenMoment.prices 5033 Bundle0629.v1 :=
  witness% EdenMoment.prices 5033 Zone629.valid1 Bundle0629.v1
private theorem check5033 : test 5033 Bundle0629.v1 (EdenMoment.prices 5033) pk5033.result = true := by decide +kernel
theorem ok5033 : Done EdenMoment.prices 5033 := ⟨Bundle0629.v1,pk5033,check5033⟩

private noncomputable def pk5034 : Packet EdenMoment.prices 5034 Bundle0629.v2 :=
  witness% EdenMoment.prices 5034 Zone629.valid2 Bundle0629.v2
private theorem check5034 : test 5034 Bundle0629.v2 (EdenMoment.prices 5034) pk5034.result = true := by decide +kernel
theorem ok5034 : Done EdenMoment.prices 5034 := ⟨Bundle0629.v2,pk5034,check5034⟩

private noncomputable def pk5035 : Packet EdenMoment.prices 5035 Bundle0629.v3 :=
  witness% EdenMoment.prices 5035 Zone629.valid3 Bundle0629.v3
private theorem check5035 : test 5035 Bundle0629.v3 (EdenMoment.prices 5035) pk5035.result = true := by decide +kernel
theorem ok5035 : Done EdenMoment.prices 5035 := ⟨Bundle0629.v3,pk5035,check5035⟩
theorem ready : Complete prices 5032 5036 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5032) (EdenMoment.single ok5033)) (EdenMoment.merge (EdenMoment.single ok5034) (EdenMoment.single ok5035)))
end TiltSeg1258
#print axioms TiltSeg1258.ready
