import TiltDB
import TiltImport
import Zone0146
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0293

private noncomputable def pk1172 : Packet EdenMoment.prices 1172 Bundle0146.v4 :=
  witness% EdenMoment.prices 1172 Zone146.valid4 Bundle0146.v4
private theorem check1172 : test 1172 Bundle0146.v4 (EdenMoment.prices 1172) pk1172.result = true := by decide +kernel
theorem ok1172 : Done EdenMoment.prices 1172 := ⟨Bundle0146.v4,pk1172,check1172⟩

private noncomputable def pk1173 : Packet EdenMoment.prices 1173 Bundle0146.v5 :=
  witness% EdenMoment.prices 1173 Zone146.valid5 Bundle0146.v5
private theorem check1173 : test 1173 Bundle0146.v5 (EdenMoment.prices 1173) pk1173.result = true := by decide +kernel
theorem ok1173 : Done EdenMoment.prices 1173 := ⟨Bundle0146.v5,pk1173,check1173⟩

private noncomputable def pk1174 : Packet EdenMoment.prices 1174 Bundle0146.v6 :=
  witness% EdenMoment.prices 1174 Zone146.valid6 Bundle0146.v6
private theorem check1174 : test 1174 Bundle0146.v6 (EdenMoment.prices 1174) pk1174.result = true := by decide +kernel
theorem ok1174 : Done EdenMoment.prices 1174 := ⟨Bundle0146.v6,pk1174,check1174⟩

private noncomputable def pk1175 : Packet EdenMoment.prices 1175 Bundle0146.v7 :=
  witness% EdenMoment.prices 1175 Zone146.valid7 Bundle0146.v7
private theorem check1175 : test 1175 Bundle0146.v7 (EdenMoment.prices 1175) pk1175.result = true := by decide +kernel
theorem ok1175 : Done EdenMoment.prices 1175 := ⟨Bundle0146.v7,pk1175,check1175⟩
theorem ready : Complete prices 1172 1176 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1172) (EdenMoment.single ok1173)) (EdenMoment.merge (EdenMoment.single ok1174) (EdenMoment.single ok1175)))
end TiltSeg0293
#print axioms TiltSeg0293.ready
