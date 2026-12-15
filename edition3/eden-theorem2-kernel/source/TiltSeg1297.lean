import TiltDB
import TiltImport
import Zone0648
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1297

private noncomputable def pk5188 : Packet EdenMoment.prices 5188 Bundle0648.v4 :=
  witness% EdenMoment.prices 5188 Zone648.valid4 Bundle0648.v4
private theorem check5188 : test 5188 Bundle0648.v4 (EdenMoment.prices 5188) pk5188.result = true := by decide +kernel
theorem ok5188 : Done EdenMoment.prices 5188 := ⟨Bundle0648.v4,pk5188,check5188⟩

private noncomputable def pk5189 : Packet EdenMoment.prices 5189 Bundle0648.v5 :=
  witness% EdenMoment.prices 5189 Zone648.valid5 Bundle0648.v5
private theorem check5189 : test 5189 Bundle0648.v5 (EdenMoment.prices 5189) pk5189.result = true := by decide +kernel
theorem ok5189 : Done EdenMoment.prices 5189 := ⟨Bundle0648.v5,pk5189,check5189⟩

private noncomputable def pk5190 : Packet EdenMoment.prices 5190 Bundle0648.v6 :=
  witness% EdenMoment.prices 5190 Zone648.valid6 Bundle0648.v6
private theorem check5190 : test 5190 Bundle0648.v6 (EdenMoment.prices 5190) pk5190.result = true := by decide +kernel
theorem ok5190 : Done EdenMoment.prices 5190 := ⟨Bundle0648.v6,pk5190,check5190⟩

private noncomputable def pk5191 : Packet EdenMoment.prices 5191 Bundle0648.v7 :=
  witness% EdenMoment.prices 5191 Zone648.valid7 Bundle0648.v7
private theorem check5191 : test 5191 Bundle0648.v7 (EdenMoment.prices 5191) pk5191.result = true := by decide +kernel
theorem ok5191 : Done EdenMoment.prices 5191 := ⟨Bundle0648.v7,pk5191,check5191⟩
theorem ready : Complete prices 5188 5192 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5188) (EdenMoment.single ok5189)) (EdenMoment.merge (EdenMoment.single ok5190) (EdenMoment.single ok5191)))
end TiltSeg1297
#print axioms TiltSeg1297.ready
