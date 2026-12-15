import TiltDB
import TiltImport
import Zone0568
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1136

private noncomputable def pk4544 : Packet EdenMoment.prices 4544 Bundle0568.v0 :=
  witness% EdenMoment.prices 4544 Zone568.valid0 Bundle0568.v0
private theorem check4544 : test 4544 Bundle0568.v0 (EdenMoment.prices 4544) pk4544.result = true := by decide +kernel
theorem ok4544 : Done EdenMoment.prices 4544 := ⟨Bundle0568.v0,pk4544,check4544⟩

private noncomputable def pk4545 : Packet EdenMoment.prices 4545 Bundle0568.v1 :=
  witness% EdenMoment.prices 4545 Zone568.valid1 Bundle0568.v1
private theorem check4545 : test 4545 Bundle0568.v1 (EdenMoment.prices 4545) pk4545.result = true := by decide +kernel
theorem ok4545 : Done EdenMoment.prices 4545 := ⟨Bundle0568.v1,pk4545,check4545⟩

private noncomputable def pk4546 : Packet EdenMoment.prices 4546 Bundle0568.v2 :=
  witness% EdenMoment.prices 4546 Zone568.valid2 Bundle0568.v2
private theorem check4546 : test 4546 Bundle0568.v2 (EdenMoment.prices 4546) pk4546.result = true := by decide +kernel
theorem ok4546 : Done EdenMoment.prices 4546 := ⟨Bundle0568.v2,pk4546,check4546⟩

private noncomputable def pk4547 : Packet EdenMoment.prices 4547 Bundle0568.v3 :=
  witness% EdenMoment.prices 4547 Zone568.valid3 Bundle0568.v3
private theorem check4547 : test 4547 Bundle0568.v3 (EdenMoment.prices 4547) pk4547.result = true := by decide +kernel
theorem ok4547 : Done EdenMoment.prices 4547 := ⟨Bundle0568.v3,pk4547,check4547⟩
theorem ready : Complete prices 4544 4548 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4544) (EdenMoment.single ok4545)) (EdenMoment.merge (EdenMoment.single ok4546) (EdenMoment.single ok4547)))
end TiltSeg1136
#print axioms TiltSeg1136.ready
