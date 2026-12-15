import TiltDB
import TiltImport
import Zone0178
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0357

private noncomputable def pk1428 : Packet EdenMoment.prices 1428 Bundle0178.v4 :=
  witness% EdenMoment.prices 1428 Zone178.valid4 Bundle0178.v4
private theorem check1428 : test 1428 Bundle0178.v4 (EdenMoment.prices 1428) pk1428.result = true := by decide +kernel
theorem ok1428 : Done EdenMoment.prices 1428 := ⟨Bundle0178.v4,pk1428,check1428⟩

private noncomputable def pk1429 : Packet EdenMoment.prices 1429 Bundle0178.v5 :=
  witness% EdenMoment.prices 1429 Zone178.valid5 Bundle0178.v5
private theorem check1429 : test 1429 Bundle0178.v5 (EdenMoment.prices 1429) pk1429.result = true := by decide +kernel
theorem ok1429 : Done EdenMoment.prices 1429 := ⟨Bundle0178.v5,pk1429,check1429⟩

private noncomputable def pk1430 : Packet EdenMoment.prices 1430 Bundle0178.v6 :=
  witness% EdenMoment.prices 1430 Zone178.valid6 Bundle0178.v6
private theorem check1430 : test 1430 Bundle0178.v6 (EdenMoment.prices 1430) pk1430.result = true := by decide +kernel
theorem ok1430 : Done EdenMoment.prices 1430 := ⟨Bundle0178.v6,pk1430,check1430⟩

private noncomputable def pk1431 : Packet EdenMoment.prices 1431 Bundle0178.v7 :=
  witness% EdenMoment.prices 1431 Zone178.valid7 Bundle0178.v7
private theorem check1431 : test 1431 Bundle0178.v7 (EdenMoment.prices 1431) pk1431.result = true := by decide +kernel
theorem ok1431 : Done EdenMoment.prices 1431 := ⟨Bundle0178.v7,pk1431,check1431⟩
theorem ready : Complete prices 1428 1432 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1428) (EdenMoment.single ok1429)) (EdenMoment.merge (EdenMoment.single ok1430) (EdenMoment.single ok1431)))
end TiltSeg0357
#print axioms TiltSeg0357.ready
