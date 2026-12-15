import TiltDB
import TiltImport
import Zone0041
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0083

private noncomputable def pk332 : Packet EdenMoment.prices 332 Bundle0041.v4 :=
  witness% EdenMoment.prices 332 Zone41.valid4 Bundle0041.v4
private theorem check332 : test 332 Bundle0041.v4 (EdenMoment.prices 332) pk332.result = true := by decide +kernel
theorem ok332 : Done EdenMoment.prices 332 := ⟨Bundle0041.v4,pk332,check332⟩

private noncomputable def pk333 : Packet EdenMoment.prices 333 Bundle0041.v5 :=
  witness% EdenMoment.prices 333 Zone41.valid5 Bundle0041.v5
private theorem check333 : test 333 Bundle0041.v5 (EdenMoment.prices 333) pk333.result = true := by decide +kernel
theorem ok333 : Done EdenMoment.prices 333 := ⟨Bundle0041.v5,pk333,check333⟩

private noncomputable def pk334 : Packet EdenMoment.prices 334 Bundle0041.v6 :=
  witness% EdenMoment.prices 334 Zone41.valid6 Bundle0041.v6
private theorem check334 : test 334 Bundle0041.v6 (EdenMoment.prices 334) pk334.result = true := by decide +kernel
theorem ok334 : Done EdenMoment.prices 334 := ⟨Bundle0041.v6,pk334,check334⟩

private noncomputable def pk335 : Packet EdenMoment.prices 335 Bundle0041.v7 :=
  witness% EdenMoment.prices 335 Zone41.valid7 Bundle0041.v7
private theorem check335 : test 335 Bundle0041.v7 (EdenMoment.prices 335) pk335.result = true := by decide +kernel
theorem ok335 : Done EdenMoment.prices 335 := ⟨Bundle0041.v7,pk335,check335⟩
theorem ready : Complete prices 332 336 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok332) (EdenMoment.single ok333)) (EdenMoment.merge (EdenMoment.single ok334) (EdenMoment.single ok335)))
end TiltSeg0083
#print axioms TiltSeg0083.ready
