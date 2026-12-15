import TiltDB
import TiltImport
import Zone0000
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0000

private noncomputable def pk0 : Packet EdenMoment.prices 0 Bundle0000.v0 :=
  witness% EdenMoment.prices 0 Zone0.valid0 Bundle0000.v0
private theorem check0 : test 0 Bundle0000.v0 (EdenMoment.prices 0) pk0.result = true := by decide +kernel
theorem ok0 : Done EdenMoment.prices 0 := ⟨Bundle0000.v0,pk0,check0⟩

private noncomputable def pk1 : Packet EdenMoment.prices 1 Bundle0000.v1 :=
  witness% EdenMoment.prices 1 Zone0.valid1 Bundle0000.v1
private theorem check1 : test 1 Bundle0000.v1 (EdenMoment.prices 1) pk1.result = true := by decide +kernel
theorem ok1 : Done EdenMoment.prices 1 := ⟨Bundle0000.v1,pk1,check1⟩

private noncomputable def pk2 : Packet EdenMoment.prices 2 Bundle0000.v2 :=
  witness% EdenMoment.prices 2 Zone0.valid2 Bundle0000.v2
private theorem check2 : test 2 Bundle0000.v2 (EdenMoment.prices 2) pk2.result = true := by decide +kernel
theorem ok2 : Done EdenMoment.prices 2 := ⟨Bundle0000.v2,pk2,check2⟩

private noncomputable def pk3 : Packet EdenMoment.prices 3 Bundle0000.v3 :=
  witness% EdenMoment.prices 3 Zone0.valid3 Bundle0000.v3
private theorem check3 : test 3 Bundle0000.v3 (EdenMoment.prices 3) pk3.result = true := by decide +kernel
theorem ok3 : Done EdenMoment.prices 3 := ⟨Bundle0000.v3,pk3,check3⟩
theorem ready : Complete prices 0 4 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok0) (EdenMoment.single ok1)) (EdenMoment.merge (EdenMoment.single ok2) (EdenMoment.single ok3)))
end TiltSeg0000
#print axioms TiltSeg0000.ready
