import TiltDB
import TiltImport
import Zone0626
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1252

private noncomputable def pk5008 : Packet EdenMoment.prices 5008 Bundle0626.v0 :=
  witness% EdenMoment.prices 5008 Zone626.valid0 Bundle0626.v0
private theorem check5008 : test 5008 Bundle0626.v0 (EdenMoment.prices 5008) pk5008.result = true := by decide +kernel
theorem ok5008 : Done EdenMoment.prices 5008 := ⟨Bundle0626.v0,pk5008,check5008⟩

private noncomputable def pk5009 : Packet EdenMoment.prices 5009 Bundle0626.v1 :=
  witness% EdenMoment.prices 5009 Zone626.valid1 Bundle0626.v1
private theorem check5009 : test 5009 Bundle0626.v1 (EdenMoment.prices 5009) pk5009.result = true := by decide +kernel
theorem ok5009 : Done EdenMoment.prices 5009 := ⟨Bundle0626.v1,pk5009,check5009⟩

private noncomputable def pk5010 : Packet EdenMoment.prices 5010 Bundle0626.v2 :=
  witness% EdenMoment.prices 5010 Zone626.valid2 Bundle0626.v2
private theorem check5010 : test 5010 Bundle0626.v2 (EdenMoment.prices 5010) pk5010.result = true := by decide +kernel
theorem ok5010 : Done EdenMoment.prices 5010 := ⟨Bundle0626.v2,pk5010,check5010⟩

private noncomputable def pk5011 : Packet EdenMoment.prices 5011 Bundle0626.v3 :=
  witness% EdenMoment.prices 5011 Zone626.valid3 Bundle0626.v3
private theorem check5011 : test 5011 Bundle0626.v3 (EdenMoment.prices 5011) pk5011.result = true := by decide +kernel
theorem ok5011 : Done EdenMoment.prices 5011 := ⟨Bundle0626.v3,pk5011,check5011⟩
theorem ready : Complete prices 5008 5012 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5008) (EdenMoment.single ok5009)) (EdenMoment.merge (EdenMoment.single ok5010) (EdenMoment.single ok5011)))
end TiltSeg1252
#print axioms TiltSeg1252.ready
