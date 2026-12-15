import TiltDB
import TiltImport
import Zone0131
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0263

private noncomputable def pk1052 : Packet EdenMoment.prices 1052 Bundle0131.v4 :=
  witness% EdenMoment.prices 1052 Zone131.valid4 Bundle0131.v4
private theorem check1052 : test 1052 Bundle0131.v4 (EdenMoment.prices 1052) pk1052.result = true := by decide +kernel
theorem ok1052 : Done EdenMoment.prices 1052 := ⟨Bundle0131.v4,pk1052,check1052⟩

private noncomputable def pk1053 : Packet EdenMoment.prices 1053 Bundle0131.v5 :=
  witness% EdenMoment.prices 1053 Zone131.valid5 Bundle0131.v5
private theorem check1053 : test 1053 Bundle0131.v5 (EdenMoment.prices 1053) pk1053.result = true := by decide +kernel
theorem ok1053 : Done EdenMoment.prices 1053 := ⟨Bundle0131.v5,pk1053,check1053⟩

private noncomputable def pk1054 : Packet EdenMoment.prices 1054 Bundle0131.v6 :=
  witness% EdenMoment.prices 1054 Zone131.valid6 Bundle0131.v6
private theorem check1054 : test 1054 Bundle0131.v6 (EdenMoment.prices 1054) pk1054.result = true := by decide +kernel
theorem ok1054 : Done EdenMoment.prices 1054 := ⟨Bundle0131.v6,pk1054,check1054⟩

private noncomputable def pk1055 : Packet EdenMoment.prices 1055 Bundle0131.v7 :=
  witness% EdenMoment.prices 1055 Zone131.valid7 Bundle0131.v7
private theorem check1055 : test 1055 Bundle0131.v7 (EdenMoment.prices 1055) pk1055.result = true := by decide +kernel
theorem ok1055 : Done EdenMoment.prices 1055 := ⟨Bundle0131.v7,pk1055,check1055⟩
theorem ready : Complete prices 1052 1056 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1052) (EdenMoment.single ok1053)) (EdenMoment.merge (EdenMoment.single ok1054) (EdenMoment.single ok1055)))
end TiltSeg0263
#print axioms TiltSeg0263.ready
