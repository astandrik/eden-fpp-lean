import TiltDB
import TiltImport
import Zone0791
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1583

private noncomputable def pk6332 : Packet EdenMoment.prices 6332 Bundle0791.v4 :=
  witness% EdenMoment.prices 6332 Zone791.valid4 Bundle0791.v4
private theorem check6332 : test 6332 Bundle0791.v4 (EdenMoment.prices 6332) pk6332.result = true := by decide +kernel
theorem ok6332 : Done EdenMoment.prices 6332 := ⟨Bundle0791.v4,pk6332,check6332⟩

private noncomputable def pk6333 : Packet EdenMoment.prices 6333 Bundle0791.v5 :=
  witness% EdenMoment.prices 6333 Zone791.valid5 Bundle0791.v5
private theorem check6333 : test 6333 Bundle0791.v5 (EdenMoment.prices 6333) pk6333.result = true := by decide +kernel
theorem ok6333 : Done EdenMoment.prices 6333 := ⟨Bundle0791.v5,pk6333,check6333⟩

private noncomputable def pk6334 : Packet EdenMoment.prices 6334 Bundle0791.v6 :=
  witness% EdenMoment.prices 6334 Zone791.valid6 Bundle0791.v6
private theorem check6334 : test 6334 Bundle0791.v6 (EdenMoment.prices 6334) pk6334.result = true := by decide +kernel
theorem ok6334 : Done EdenMoment.prices 6334 := ⟨Bundle0791.v6,pk6334,check6334⟩

private noncomputable def pk6335 : Packet EdenMoment.prices 6335 Bundle0791.v7 :=
  witness% EdenMoment.prices 6335 Zone791.valid7 Bundle0791.v7
private theorem check6335 : test 6335 Bundle0791.v7 (EdenMoment.prices 6335) pk6335.result = true := by decide +kernel
theorem ok6335 : Done EdenMoment.prices 6335 := ⟨Bundle0791.v7,pk6335,check6335⟩
theorem ready : Complete prices 6332 6336 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6332) (EdenMoment.single ok6333)) (EdenMoment.merge (EdenMoment.single ok6334) (EdenMoment.single ok6335)))
end TiltSeg1583
#print axioms TiltSeg1583.ready
