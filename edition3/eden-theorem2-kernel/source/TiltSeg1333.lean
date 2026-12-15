import TiltDB
import TiltImport
import Zone0666
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1333

private noncomputable def pk5332 : Packet EdenMoment.prices 5332 Bundle0666.v4 :=
  witness% EdenMoment.prices 5332 Zone666.valid4 Bundle0666.v4
private theorem check5332 : test 5332 Bundle0666.v4 (EdenMoment.prices 5332) pk5332.result = true := by decide +kernel
theorem ok5332 : Done EdenMoment.prices 5332 := ⟨Bundle0666.v4,pk5332,check5332⟩

private noncomputable def pk5333 : Packet EdenMoment.prices 5333 Bundle0666.v5 :=
  witness% EdenMoment.prices 5333 Zone666.valid5 Bundle0666.v5
private theorem check5333 : test 5333 Bundle0666.v5 (EdenMoment.prices 5333) pk5333.result = true := by decide +kernel
theorem ok5333 : Done EdenMoment.prices 5333 := ⟨Bundle0666.v5,pk5333,check5333⟩

private noncomputable def pk5334 : Packet EdenMoment.prices 5334 Bundle0666.v6 :=
  witness% EdenMoment.prices 5334 Zone666.valid6 Bundle0666.v6
private theorem check5334 : test 5334 Bundle0666.v6 (EdenMoment.prices 5334) pk5334.result = true := by decide +kernel
theorem ok5334 : Done EdenMoment.prices 5334 := ⟨Bundle0666.v6,pk5334,check5334⟩

private noncomputable def pk5335 : Packet EdenMoment.prices 5335 Bundle0666.v7 :=
  witness% EdenMoment.prices 5335 Zone666.valid7 Bundle0666.v7
private theorem check5335 : test 5335 Bundle0666.v7 (EdenMoment.prices 5335) pk5335.result = true := by decide +kernel
theorem ok5335 : Done EdenMoment.prices 5335 := ⟨Bundle0666.v7,pk5335,check5335⟩
theorem ready : Complete prices 5332 5336 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5332) (EdenMoment.single ok5333)) (EdenMoment.merge (EdenMoment.single ok5334) (EdenMoment.single ok5335)))
end TiltSeg1333
#print axioms TiltSeg1333.ready
