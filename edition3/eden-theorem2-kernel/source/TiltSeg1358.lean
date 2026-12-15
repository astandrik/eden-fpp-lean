import TiltDB
import TiltImport
import Zone0679
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1358

private noncomputable def pk5432 : Packet EdenMoment.prices 5432 Bundle0679.v0 :=
  witness% EdenMoment.prices 5432 Zone679.valid0 Bundle0679.v0
private theorem check5432 : test 5432 Bundle0679.v0 (EdenMoment.prices 5432) pk5432.result = true := by decide +kernel
theorem ok5432 : Done EdenMoment.prices 5432 := ⟨Bundle0679.v0,pk5432,check5432⟩

private noncomputable def pk5433 : Packet EdenMoment.prices 5433 Bundle0679.v1 :=
  witness% EdenMoment.prices 5433 Zone679.valid1 Bundle0679.v1
private theorem check5433 : test 5433 Bundle0679.v1 (EdenMoment.prices 5433) pk5433.result = true := by decide +kernel
theorem ok5433 : Done EdenMoment.prices 5433 := ⟨Bundle0679.v1,pk5433,check5433⟩

private noncomputable def pk5434 : Packet EdenMoment.prices 5434 Bundle0679.v2 :=
  witness% EdenMoment.prices 5434 Zone679.valid2 Bundle0679.v2
private theorem check5434 : test 5434 Bundle0679.v2 (EdenMoment.prices 5434) pk5434.result = true := by decide +kernel
theorem ok5434 : Done EdenMoment.prices 5434 := ⟨Bundle0679.v2,pk5434,check5434⟩

private noncomputable def pk5435 : Packet EdenMoment.prices 5435 Bundle0679.v3 :=
  witness% EdenMoment.prices 5435 Zone679.valid3 Bundle0679.v3
private theorem check5435 : test 5435 Bundle0679.v3 (EdenMoment.prices 5435) pk5435.result = true := by decide +kernel
theorem ok5435 : Done EdenMoment.prices 5435 := ⟨Bundle0679.v3,pk5435,check5435⟩
theorem ready : Complete prices 5432 5436 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5432) (EdenMoment.single ok5433)) (EdenMoment.merge (EdenMoment.single ok5434) (EdenMoment.single ok5435)))
end TiltSeg1358
#print axioms TiltSeg1358.ready
