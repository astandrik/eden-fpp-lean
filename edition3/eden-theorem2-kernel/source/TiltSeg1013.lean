import TiltDB
import TiltImport
import Zone0506
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1013

private noncomputable def pk4052 : Packet EdenMoment.prices 4052 Bundle0506.v4 :=
  witness% EdenMoment.prices 4052 Zone506.valid4 Bundle0506.v4
private theorem check4052 : test 4052 Bundle0506.v4 (EdenMoment.prices 4052) pk4052.result = true := by decide +kernel
theorem ok4052 : Done EdenMoment.prices 4052 := ⟨Bundle0506.v4,pk4052,check4052⟩

private noncomputable def pk4053 : Packet EdenMoment.prices 4053 Bundle0506.v5 :=
  witness% EdenMoment.prices 4053 Zone506.valid5 Bundle0506.v5
private theorem check4053 : test 4053 Bundle0506.v5 (EdenMoment.prices 4053) pk4053.result = true := by decide +kernel
theorem ok4053 : Done EdenMoment.prices 4053 := ⟨Bundle0506.v5,pk4053,check4053⟩

private noncomputable def pk4054 : Packet EdenMoment.prices 4054 Bundle0506.v6 :=
  witness% EdenMoment.prices 4054 Zone506.valid6 Bundle0506.v6
private theorem check4054 : test 4054 Bundle0506.v6 (EdenMoment.prices 4054) pk4054.result = true := by decide +kernel
theorem ok4054 : Done EdenMoment.prices 4054 := ⟨Bundle0506.v6,pk4054,check4054⟩

private noncomputable def pk4055 : Packet EdenMoment.prices 4055 Bundle0506.v7 :=
  witness% EdenMoment.prices 4055 Zone506.valid7 Bundle0506.v7
private theorem check4055 : test 4055 Bundle0506.v7 (EdenMoment.prices 4055) pk4055.result = true := by decide +kernel
theorem ok4055 : Done EdenMoment.prices 4055 := ⟨Bundle0506.v7,pk4055,check4055⟩
theorem ready : Complete prices 4052 4056 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4052) (EdenMoment.single ok4053)) (EdenMoment.merge (EdenMoment.single ok4054) (EdenMoment.single ok4055)))
end TiltSeg1013
#print axioms TiltSeg1013.ready
