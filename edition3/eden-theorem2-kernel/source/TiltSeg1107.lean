import TiltDB
import TiltImport
import Zone0553
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1107

private noncomputable def pk4428 : Packet EdenMoment.prices 4428 Bundle0553.v4 :=
  witness% EdenMoment.prices 4428 Zone553.valid4 Bundle0553.v4
private theorem check4428 : test 4428 Bundle0553.v4 (EdenMoment.prices 4428) pk4428.result = true := by decide +kernel
theorem ok4428 : Done EdenMoment.prices 4428 := ⟨Bundle0553.v4,pk4428,check4428⟩

private noncomputable def pk4429 : Packet EdenMoment.prices 4429 Bundle0553.v5 :=
  witness% EdenMoment.prices 4429 Zone553.valid5 Bundle0553.v5
private theorem check4429 : test 4429 Bundle0553.v5 (EdenMoment.prices 4429) pk4429.result = true := by decide +kernel
theorem ok4429 : Done EdenMoment.prices 4429 := ⟨Bundle0553.v5,pk4429,check4429⟩

private noncomputable def pk4430 : Packet EdenMoment.prices 4430 Bundle0553.v6 :=
  witness% EdenMoment.prices 4430 Zone553.valid6 Bundle0553.v6
private theorem check4430 : test 4430 Bundle0553.v6 (EdenMoment.prices 4430) pk4430.result = true := by decide +kernel
theorem ok4430 : Done EdenMoment.prices 4430 := ⟨Bundle0553.v6,pk4430,check4430⟩

private noncomputable def pk4431 : Packet EdenMoment.prices 4431 Bundle0553.v7 :=
  witness% EdenMoment.prices 4431 Zone553.valid7 Bundle0553.v7
private theorem check4431 : test 4431 Bundle0553.v7 (EdenMoment.prices 4431) pk4431.result = true := by decide +kernel
theorem ok4431 : Done EdenMoment.prices 4431 := ⟨Bundle0553.v7,pk4431,check4431⟩
theorem ready : Complete prices 4428 4432 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4428) (EdenMoment.single ok4429)) (EdenMoment.merge (EdenMoment.single ok4430) (EdenMoment.single ok4431)))
end TiltSeg1107
#print axioms TiltSeg1107.ready
