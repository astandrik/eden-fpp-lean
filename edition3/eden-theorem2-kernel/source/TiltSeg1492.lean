import TiltDB
import TiltImport
import Zone0746
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1492

private noncomputable def pk5968 : Packet EdenMoment.prices 5968 Bundle0746.v0 :=
  witness% EdenMoment.prices 5968 Zone746.valid0 Bundle0746.v0
private theorem check5968 : test 5968 Bundle0746.v0 (EdenMoment.prices 5968) pk5968.result = true := by decide +kernel
theorem ok5968 : Done EdenMoment.prices 5968 := ⟨Bundle0746.v0,pk5968,check5968⟩

private noncomputable def pk5969 : Packet EdenMoment.prices 5969 Bundle0746.v1 :=
  witness% EdenMoment.prices 5969 Zone746.valid1 Bundle0746.v1
private theorem check5969 : test 5969 Bundle0746.v1 (EdenMoment.prices 5969) pk5969.result = true := by decide +kernel
theorem ok5969 : Done EdenMoment.prices 5969 := ⟨Bundle0746.v1,pk5969,check5969⟩

private noncomputable def pk5970 : Packet EdenMoment.prices 5970 Bundle0746.v2 :=
  witness% EdenMoment.prices 5970 Zone746.valid2 Bundle0746.v2
private theorem check5970 : test 5970 Bundle0746.v2 (EdenMoment.prices 5970) pk5970.result = true := by decide +kernel
theorem ok5970 : Done EdenMoment.prices 5970 := ⟨Bundle0746.v2,pk5970,check5970⟩

private noncomputable def pk5971 : Packet EdenMoment.prices 5971 Bundle0746.v3 :=
  witness% EdenMoment.prices 5971 Zone746.valid3 Bundle0746.v3
private theorem check5971 : test 5971 Bundle0746.v3 (EdenMoment.prices 5971) pk5971.result = true := by decide +kernel
theorem ok5971 : Done EdenMoment.prices 5971 := ⟨Bundle0746.v3,pk5971,check5971⟩
theorem ready : Complete prices 5968 5972 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5968) (EdenMoment.single ok5969)) (EdenMoment.merge (EdenMoment.single ok5970) (EdenMoment.single ok5971)))
end TiltSeg1492
#print axioms TiltSeg1492.ready
