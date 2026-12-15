import TiltDB
import TiltImport
import Zone0291
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0583

private noncomputable def pk2332 : Packet EdenMoment.prices 2332 Bundle0291.v4 :=
  witness% EdenMoment.prices 2332 Zone291.valid4 Bundle0291.v4
private theorem check2332 : test 2332 Bundle0291.v4 (EdenMoment.prices 2332) pk2332.result = true := by decide +kernel
theorem ok2332 : Done EdenMoment.prices 2332 := ⟨Bundle0291.v4,pk2332,check2332⟩

private noncomputable def pk2333 : Packet EdenMoment.prices 2333 Bundle0291.v5 :=
  witness% EdenMoment.prices 2333 Zone291.valid5 Bundle0291.v5
private theorem check2333 : test 2333 Bundle0291.v5 (EdenMoment.prices 2333) pk2333.result = true := by decide +kernel
theorem ok2333 : Done EdenMoment.prices 2333 := ⟨Bundle0291.v5,pk2333,check2333⟩

private noncomputable def pk2334 : Packet EdenMoment.prices 2334 Bundle0291.v6 :=
  witness% EdenMoment.prices 2334 Zone291.valid6 Bundle0291.v6
private theorem check2334 : test 2334 Bundle0291.v6 (EdenMoment.prices 2334) pk2334.result = true := by decide +kernel
theorem ok2334 : Done EdenMoment.prices 2334 := ⟨Bundle0291.v6,pk2334,check2334⟩

private noncomputable def pk2335 : Packet EdenMoment.prices 2335 Bundle0291.v7 :=
  witness% EdenMoment.prices 2335 Zone291.valid7 Bundle0291.v7
private theorem check2335 : test 2335 Bundle0291.v7 (EdenMoment.prices 2335) pk2335.result = true := by decide +kernel
theorem ok2335 : Done EdenMoment.prices 2335 := ⟨Bundle0291.v7,pk2335,check2335⟩
theorem ready : Complete prices 2332 2336 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2332) (EdenMoment.single ok2333)) (EdenMoment.merge (EdenMoment.single ok2334) (EdenMoment.single ok2335)))
end TiltSeg0583
#print axioms TiltSeg0583.ready
