import TiltDB
import TiltImport
import Zone0626
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1253

private noncomputable def pk5012 : Packet EdenMoment.prices 5012 Bundle0626.v4 :=
  witness% EdenMoment.prices 5012 Zone626.valid4 Bundle0626.v4
private theorem check5012 : test 5012 Bundle0626.v4 (EdenMoment.prices 5012) pk5012.result = true := by decide +kernel
theorem ok5012 : Done EdenMoment.prices 5012 := ⟨Bundle0626.v4,pk5012,check5012⟩

private noncomputable def pk5013 : Packet EdenMoment.prices 5013 Bundle0626.v5 :=
  witness% EdenMoment.prices 5013 Zone626.valid5 Bundle0626.v5
private theorem check5013 : test 5013 Bundle0626.v5 (EdenMoment.prices 5013) pk5013.result = true := by decide +kernel
theorem ok5013 : Done EdenMoment.prices 5013 := ⟨Bundle0626.v5,pk5013,check5013⟩

private noncomputable def pk5014 : Packet EdenMoment.prices 5014 Bundle0626.v6 :=
  witness% EdenMoment.prices 5014 Zone626.valid6 Bundle0626.v6
private theorem check5014 : test 5014 Bundle0626.v6 (EdenMoment.prices 5014) pk5014.result = true := by decide +kernel
theorem ok5014 : Done EdenMoment.prices 5014 := ⟨Bundle0626.v6,pk5014,check5014⟩

private noncomputable def pk5015 : Packet EdenMoment.prices 5015 Bundle0626.v7 :=
  witness% EdenMoment.prices 5015 Zone626.valid7 Bundle0626.v7
private theorem check5015 : test 5015 Bundle0626.v7 (EdenMoment.prices 5015) pk5015.result = true := by decide +kernel
theorem ok5015 : Done EdenMoment.prices 5015 := ⟨Bundle0626.v7,pk5015,check5015⟩
theorem ready : Complete prices 5012 5016 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5012) (EdenMoment.single ok5013)) (EdenMoment.merge (EdenMoment.single ok5014) (EdenMoment.single ok5015)))
end TiltSeg1253
#print axioms TiltSeg1253.ready
