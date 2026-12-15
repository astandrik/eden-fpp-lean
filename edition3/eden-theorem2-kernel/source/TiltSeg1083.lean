import TiltDB
import TiltImport
import Zone0541
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1083

private noncomputable def pk4332 : Packet EdenMoment.prices 4332 Bundle0541.v4 :=
  witness% EdenMoment.prices 4332 Zone541.valid4 Bundle0541.v4
private theorem check4332 : test 4332 Bundle0541.v4 (EdenMoment.prices 4332) pk4332.result = true := by decide +kernel
theorem ok4332 : Done EdenMoment.prices 4332 := ⟨Bundle0541.v4,pk4332,check4332⟩

private noncomputable def pk4333 : Packet EdenMoment.prices 4333 Bundle0541.v5 :=
  witness% EdenMoment.prices 4333 Zone541.valid5 Bundle0541.v5
private theorem check4333 : test 4333 Bundle0541.v5 (EdenMoment.prices 4333) pk4333.result = true := by decide +kernel
theorem ok4333 : Done EdenMoment.prices 4333 := ⟨Bundle0541.v5,pk4333,check4333⟩

private noncomputable def pk4334 : Packet EdenMoment.prices 4334 Bundle0541.v6 :=
  witness% EdenMoment.prices 4334 Zone541.valid6 Bundle0541.v6
private theorem check4334 : test 4334 Bundle0541.v6 (EdenMoment.prices 4334) pk4334.result = true := by decide +kernel
theorem ok4334 : Done EdenMoment.prices 4334 := ⟨Bundle0541.v6,pk4334,check4334⟩

private noncomputable def pk4335 : Packet EdenMoment.prices 4335 Bundle0541.v7 :=
  witness% EdenMoment.prices 4335 Zone541.valid7 Bundle0541.v7
private theorem check4335 : test 4335 Bundle0541.v7 (EdenMoment.prices 4335) pk4335.result = true := by decide +kernel
theorem ok4335 : Done EdenMoment.prices 4335 := ⟨Bundle0541.v7,pk4335,check4335⟩
theorem ready : Complete prices 4332 4336 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4332) (EdenMoment.single ok4333)) (EdenMoment.merge (EdenMoment.single ok4334) (EdenMoment.single ok4335)))
end TiltSeg1083
#print axioms TiltSeg1083.ready
