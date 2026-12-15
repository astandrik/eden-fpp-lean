import TiltDB
import TiltImport
import Zone0646
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1293

private noncomputable def pk5172 : Packet EdenMoment.prices 5172 Bundle0646.v4 :=
  witness% EdenMoment.prices 5172 Zone646.valid4 Bundle0646.v4
private theorem check5172 : test 5172 Bundle0646.v4 (EdenMoment.prices 5172) pk5172.result = true := by decide +kernel
theorem ok5172 : Done EdenMoment.prices 5172 := ⟨Bundle0646.v4,pk5172,check5172⟩

private noncomputable def pk5173 : Packet EdenMoment.prices 5173 Bundle0646.v5 :=
  witness% EdenMoment.prices 5173 Zone646.valid5 Bundle0646.v5
private theorem check5173 : test 5173 Bundle0646.v5 (EdenMoment.prices 5173) pk5173.result = true := by decide +kernel
theorem ok5173 : Done EdenMoment.prices 5173 := ⟨Bundle0646.v5,pk5173,check5173⟩

private noncomputable def pk5174 : Packet EdenMoment.prices 5174 Bundle0646.v6 :=
  witness% EdenMoment.prices 5174 Zone646.valid6 Bundle0646.v6
private theorem check5174 : test 5174 Bundle0646.v6 (EdenMoment.prices 5174) pk5174.result = true := by decide +kernel
theorem ok5174 : Done EdenMoment.prices 5174 := ⟨Bundle0646.v6,pk5174,check5174⟩

private noncomputable def pk5175 : Packet EdenMoment.prices 5175 Bundle0646.v7 :=
  witness% EdenMoment.prices 5175 Zone646.valid7 Bundle0646.v7
private theorem check5175 : test 5175 Bundle0646.v7 (EdenMoment.prices 5175) pk5175.result = true := by decide +kernel
theorem ok5175 : Done EdenMoment.prices 5175 := ⟨Bundle0646.v7,pk5175,check5175⟩
theorem ready : Complete prices 5172 5176 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5172) (EdenMoment.single ok5173)) (EdenMoment.merge (EdenMoment.single ok5174) (EdenMoment.single ok5175)))
end TiltSeg1293
#print axioms TiltSeg1293.ready
