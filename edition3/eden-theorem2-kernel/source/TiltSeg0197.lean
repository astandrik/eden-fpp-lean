import TiltDB
import TiltImport
import Zone0098
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0197

private noncomputable def pk788 : Packet EdenMoment.prices 788 Bundle0098.v4 :=
  witness% EdenMoment.prices 788 Zone98.valid4 Bundle0098.v4
private theorem check788 : test 788 Bundle0098.v4 (EdenMoment.prices 788) pk788.result = true := by decide +kernel
theorem ok788 : Done EdenMoment.prices 788 := ⟨Bundle0098.v4,pk788,check788⟩

private noncomputable def pk789 : Packet EdenMoment.prices 789 Bundle0098.v5 :=
  witness% EdenMoment.prices 789 Zone98.valid5 Bundle0098.v5
private theorem check789 : test 789 Bundle0098.v5 (EdenMoment.prices 789) pk789.result = true := by decide +kernel
theorem ok789 : Done EdenMoment.prices 789 := ⟨Bundle0098.v5,pk789,check789⟩

private noncomputable def pk790 : Packet EdenMoment.prices 790 Bundle0098.v6 :=
  witness% EdenMoment.prices 790 Zone98.valid6 Bundle0098.v6
private theorem check790 : test 790 Bundle0098.v6 (EdenMoment.prices 790) pk790.result = true := by decide +kernel
theorem ok790 : Done EdenMoment.prices 790 := ⟨Bundle0098.v6,pk790,check790⟩

private noncomputable def pk791 : Packet EdenMoment.prices 791 Bundle0098.v7 :=
  witness% EdenMoment.prices 791 Zone98.valid7 Bundle0098.v7
private theorem check791 : test 791 Bundle0098.v7 (EdenMoment.prices 791) pk791.result = true := by decide +kernel
theorem ok791 : Done EdenMoment.prices 791 := ⟨Bundle0098.v7,pk791,check791⟩
theorem ready : Complete prices 788 792 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok788) (EdenMoment.single ok789)) (EdenMoment.merge (EdenMoment.single ok790) (EdenMoment.single ok791)))
end TiltSeg0197
#print axioms TiltSeg0197.ready
