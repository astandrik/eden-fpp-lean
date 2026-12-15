import TiltDB
import TiltImport
import Zone0631
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1263

private noncomputable def pk5052 : Packet EdenMoment.prices 5052 Bundle0631.v4 :=
  witness% EdenMoment.prices 5052 Zone631.valid4 Bundle0631.v4
private theorem check5052 : test 5052 Bundle0631.v4 (EdenMoment.prices 5052) pk5052.result = true := by decide +kernel
theorem ok5052 : Done EdenMoment.prices 5052 := ⟨Bundle0631.v4,pk5052,check5052⟩

private noncomputable def pk5053 : Packet EdenMoment.prices 5053 Bundle0631.v5 :=
  witness% EdenMoment.prices 5053 Zone631.valid5 Bundle0631.v5
private theorem check5053 : test 5053 Bundle0631.v5 (EdenMoment.prices 5053) pk5053.result = true := by decide +kernel
theorem ok5053 : Done EdenMoment.prices 5053 := ⟨Bundle0631.v5,pk5053,check5053⟩

private noncomputable def pk5054 : Packet EdenMoment.prices 5054 Bundle0631.v6 :=
  witness% EdenMoment.prices 5054 Zone631.valid6 Bundle0631.v6
private theorem check5054 : test 5054 Bundle0631.v6 (EdenMoment.prices 5054) pk5054.result = true := by decide +kernel
theorem ok5054 : Done EdenMoment.prices 5054 := ⟨Bundle0631.v6,pk5054,check5054⟩

private noncomputable def pk5055 : Packet EdenMoment.prices 5055 Bundle0631.v7 :=
  witness% EdenMoment.prices 5055 Zone631.valid7 Bundle0631.v7
private theorem check5055 : test 5055 Bundle0631.v7 (EdenMoment.prices 5055) pk5055.result = true := by decide +kernel
theorem ok5055 : Done EdenMoment.prices 5055 := ⟨Bundle0631.v7,pk5055,check5055⟩
theorem ready : Complete prices 5052 5056 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5052) (EdenMoment.single ok5053)) (EdenMoment.merge (EdenMoment.single ok5054) (EdenMoment.single ok5055)))
end TiltSeg1263
#print axioms TiltSeg1263.ready
