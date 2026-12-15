import TiltDB
import TiltImport
import Zone0554
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1108

private noncomputable def pk4432 : Packet EdenMoment.prices 4432 Bundle0554.v0 :=
  witness% EdenMoment.prices 4432 Zone554.valid0 Bundle0554.v0
private theorem check4432 : test 4432 Bundle0554.v0 (EdenMoment.prices 4432) pk4432.result = true := by decide +kernel
theorem ok4432 : Done EdenMoment.prices 4432 := ⟨Bundle0554.v0,pk4432,check4432⟩

private noncomputable def pk4433 : Packet EdenMoment.prices 4433 Bundle0554.v1 :=
  witness% EdenMoment.prices 4433 Zone554.valid1 Bundle0554.v1
private theorem check4433 : test 4433 Bundle0554.v1 (EdenMoment.prices 4433) pk4433.result = true := by decide +kernel
theorem ok4433 : Done EdenMoment.prices 4433 := ⟨Bundle0554.v1,pk4433,check4433⟩

private noncomputable def pk4434 : Packet EdenMoment.prices 4434 Bundle0554.v2 :=
  witness% EdenMoment.prices 4434 Zone554.valid2 Bundle0554.v2
private theorem check4434 : test 4434 Bundle0554.v2 (EdenMoment.prices 4434) pk4434.result = true := by decide +kernel
theorem ok4434 : Done EdenMoment.prices 4434 := ⟨Bundle0554.v2,pk4434,check4434⟩

private noncomputable def pk4435 : Packet EdenMoment.prices 4435 Bundle0554.v3 :=
  witness% EdenMoment.prices 4435 Zone554.valid3 Bundle0554.v3
private theorem check4435 : test 4435 Bundle0554.v3 (EdenMoment.prices 4435) pk4435.result = true := by decide +kernel
theorem ok4435 : Done EdenMoment.prices 4435 := ⟨Bundle0554.v3,pk4435,check4435⟩
theorem ready : Complete prices 4432 4436 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4432) (EdenMoment.single ok4433)) (EdenMoment.merge (EdenMoment.single ok4434) (EdenMoment.single ok4435)))
end TiltSeg1108
#print axioms TiltSeg1108.ready
