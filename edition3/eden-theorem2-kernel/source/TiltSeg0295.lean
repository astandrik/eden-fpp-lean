import TiltDB
import TiltImport
import Zone0147
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0295

private noncomputable def pk1180 : Packet EdenMoment.prices 1180 Bundle0147.v4 :=
  witness% EdenMoment.prices 1180 Zone147.valid4 Bundle0147.v4
private theorem check1180 : test 1180 Bundle0147.v4 (EdenMoment.prices 1180) pk1180.result = true := by decide +kernel
theorem ok1180 : Done EdenMoment.prices 1180 := ⟨Bundle0147.v4,pk1180,check1180⟩

private noncomputable def pk1181 : Packet EdenMoment.prices 1181 Bundle0147.v5 :=
  witness% EdenMoment.prices 1181 Zone147.valid5 Bundle0147.v5
private theorem check1181 : test 1181 Bundle0147.v5 (EdenMoment.prices 1181) pk1181.result = true := by decide +kernel
theorem ok1181 : Done EdenMoment.prices 1181 := ⟨Bundle0147.v5,pk1181,check1181⟩

private noncomputable def pk1182 : Packet EdenMoment.prices 1182 Bundle0147.v6 :=
  witness% EdenMoment.prices 1182 Zone147.valid6 Bundle0147.v6
private theorem check1182 : test 1182 Bundle0147.v6 (EdenMoment.prices 1182) pk1182.result = true := by decide +kernel
theorem ok1182 : Done EdenMoment.prices 1182 := ⟨Bundle0147.v6,pk1182,check1182⟩

private noncomputable def pk1183 : Packet EdenMoment.prices 1183 Bundle0147.v7 :=
  witness% EdenMoment.prices 1183 Zone147.valid7 Bundle0147.v7
private theorem check1183 : test 1183 Bundle0147.v7 (EdenMoment.prices 1183) pk1183.result = true := by decide +kernel
theorem ok1183 : Done EdenMoment.prices 1183 := ⟨Bundle0147.v7,pk1183,check1183⟩
theorem ready : Complete prices 1180 1184 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1180) (EdenMoment.single ok1181)) (EdenMoment.merge (EdenMoment.single ok1182) (EdenMoment.single ok1183)))
end TiltSeg0295
#print axioms TiltSeg0295.ready
