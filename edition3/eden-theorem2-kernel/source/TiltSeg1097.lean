import TiltDB
import TiltImport
import Zone0548
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1097

private noncomputable def pk4388 : Packet EdenMoment.prices 4388 Bundle0548.v4 :=
  witness% EdenMoment.prices 4388 Zone548.valid4 Bundle0548.v4
private theorem check4388 : test 4388 Bundle0548.v4 (EdenMoment.prices 4388) pk4388.result = true := by decide +kernel
theorem ok4388 : Done EdenMoment.prices 4388 := ⟨Bundle0548.v4,pk4388,check4388⟩

private noncomputable def pk4389 : Packet EdenMoment.prices 4389 Bundle0548.v5 :=
  witness% EdenMoment.prices 4389 Zone548.valid5 Bundle0548.v5
private theorem check4389 : test 4389 Bundle0548.v5 (EdenMoment.prices 4389) pk4389.result = true := by decide +kernel
theorem ok4389 : Done EdenMoment.prices 4389 := ⟨Bundle0548.v5,pk4389,check4389⟩

private noncomputable def pk4390 : Packet EdenMoment.prices 4390 Bundle0548.v6 :=
  witness% EdenMoment.prices 4390 Zone548.valid6 Bundle0548.v6
private theorem check4390 : test 4390 Bundle0548.v6 (EdenMoment.prices 4390) pk4390.result = true := by decide +kernel
theorem ok4390 : Done EdenMoment.prices 4390 := ⟨Bundle0548.v6,pk4390,check4390⟩

private noncomputable def pk4391 : Packet EdenMoment.prices 4391 Bundle0548.v7 :=
  witness% EdenMoment.prices 4391 Zone548.valid7 Bundle0548.v7
private theorem check4391 : test 4391 Bundle0548.v7 (EdenMoment.prices 4391) pk4391.result = true := by decide +kernel
theorem ok4391 : Done EdenMoment.prices 4391 := ⟨Bundle0548.v7,pk4391,check4391⟩
theorem ready : Complete prices 4388 4392 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4388) (EdenMoment.single ok4389)) (EdenMoment.merge (EdenMoment.single ok4390) (EdenMoment.single ok4391)))
end TiltSeg1097
#print axioms TiltSeg1097.ready
