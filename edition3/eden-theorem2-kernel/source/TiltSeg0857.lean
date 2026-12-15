import TiltDB
import TiltImport
import Zone0428
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0857

private noncomputable def pk3428 : Packet EdenMoment.prices 3428 Bundle0428.v4 :=
  witness% EdenMoment.prices 3428 Zone428.valid4 Bundle0428.v4
private theorem check3428 : test 3428 Bundle0428.v4 (EdenMoment.prices 3428) pk3428.result = true := by decide +kernel
theorem ok3428 : Done EdenMoment.prices 3428 := ⟨Bundle0428.v4,pk3428,check3428⟩

private noncomputable def pk3429 : Packet EdenMoment.prices 3429 Bundle0428.v5 :=
  witness% EdenMoment.prices 3429 Zone428.valid5 Bundle0428.v5
private theorem check3429 : test 3429 Bundle0428.v5 (EdenMoment.prices 3429) pk3429.result = true := by decide +kernel
theorem ok3429 : Done EdenMoment.prices 3429 := ⟨Bundle0428.v5,pk3429,check3429⟩

private noncomputable def pk3430 : Packet EdenMoment.prices 3430 Bundle0428.v6 :=
  witness% EdenMoment.prices 3430 Zone428.valid6 Bundle0428.v6
private theorem check3430 : test 3430 Bundle0428.v6 (EdenMoment.prices 3430) pk3430.result = true := by decide +kernel
theorem ok3430 : Done EdenMoment.prices 3430 := ⟨Bundle0428.v6,pk3430,check3430⟩

private noncomputable def pk3431 : Packet EdenMoment.prices 3431 Bundle0428.v7 :=
  witness% EdenMoment.prices 3431 Zone428.valid7 Bundle0428.v7
private theorem check3431 : test 3431 Bundle0428.v7 (EdenMoment.prices 3431) pk3431.result = true := by decide +kernel
theorem ok3431 : Done EdenMoment.prices 3431 := ⟨Bundle0428.v7,pk3431,check3431⟩
theorem ready : Complete prices 3428 3432 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3428) (EdenMoment.single ok3429)) (EdenMoment.merge (EdenMoment.single ok3430) (EdenMoment.single ok3431)))
end TiltSeg0857
#print axioms TiltSeg0857.ready
