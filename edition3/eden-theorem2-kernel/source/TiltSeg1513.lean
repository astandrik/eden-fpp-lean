import TiltDB
import TiltImport
import Zone0756
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1513

private noncomputable def pk6052 : Packet EdenMoment.prices 6052 Bundle0756.v4 :=
  witness% EdenMoment.prices 6052 Zone756.valid4 Bundle0756.v4
private theorem check6052 : test 6052 Bundle0756.v4 (EdenMoment.prices 6052) pk6052.result = true := by decide +kernel
theorem ok6052 : Done EdenMoment.prices 6052 := ⟨Bundle0756.v4,pk6052,check6052⟩

private noncomputable def pk6053 : Packet EdenMoment.prices 6053 Bundle0756.v5 :=
  witness% EdenMoment.prices 6053 Zone756.valid5 Bundle0756.v5
private theorem check6053 : test 6053 Bundle0756.v5 (EdenMoment.prices 6053) pk6053.result = true := by decide +kernel
theorem ok6053 : Done EdenMoment.prices 6053 := ⟨Bundle0756.v5,pk6053,check6053⟩

private noncomputable def pk6054 : Packet EdenMoment.prices 6054 Bundle0756.v6 :=
  witness% EdenMoment.prices 6054 Zone756.valid6 Bundle0756.v6
private theorem check6054 : test 6054 Bundle0756.v6 (EdenMoment.prices 6054) pk6054.result = true := by decide +kernel
theorem ok6054 : Done EdenMoment.prices 6054 := ⟨Bundle0756.v6,pk6054,check6054⟩

private noncomputable def pk6055 : Packet EdenMoment.prices 6055 Bundle0756.v7 :=
  witness% EdenMoment.prices 6055 Zone756.valid7 Bundle0756.v7
private theorem check6055 : test 6055 Bundle0756.v7 (EdenMoment.prices 6055) pk6055.result = true := by decide +kernel
theorem ok6055 : Done EdenMoment.prices 6055 := ⟨Bundle0756.v7,pk6055,check6055⟩
theorem ready : Complete prices 6052 6056 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6052) (EdenMoment.single ok6053)) (EdenMoment.merge (EdenMoment.single ok6054) (EdenMoment.single ok6055)))
end TiltSeg1513
#print axioms TiltSeg1513.ready
