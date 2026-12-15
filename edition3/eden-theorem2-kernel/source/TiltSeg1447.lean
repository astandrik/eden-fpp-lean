import TiltDB
import TiltImport
import Zone0723
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1447

private noncomputable def pk5788 : Packet EdenMoment.prices 5788 Bundle0723.v4 :=
  witness% EdenMoment.prices 5788 Zone723.valid4 Bundle0723.v4
private theorem check5788 : test 5788 Bundle0723.v4 (EdenMoment.prices 5788) pk5788.result = true := by decide +kernel
theorem ok5788 : Done EdenMoment.prices 5788 := ⟨Bundle0723.v4,pk5788,check5788⟩

private noncomputable def pk5789 : Packet EdenMoment.prices 5789 Bundle0723.v5 :=
  witness% EdenMoment.prices 5789 Zone723.valid5 Bundle0723.v5
private theorem check5789 : test 5789 Bundle0723.v5 (EdenMoment.prices 5789) pk5789.result = true := by decide +kernel
theorem ok5789 : Done EdenMoment.prices 5789 := ⟨Bundle0723.v5,pk5789,check5789⟩

private noncomputable def pk5790 : Packet EdenMoment.prices 5790 Bundle0723.v6 :=
  witness% EdenMoment.prices 5790 Zone723.valid6 Bundle0723.v6
private theorem check5790 : test 5790 Bundle0723.v6 (EdenMoment.prices 5790) pk5790.result = true := by decide +kernel
theorem ok5790 : Done EdenMoment.prices 5790 := ⟨Bundle0723.v6,pk5790,check5790⟩

private noncomputable def pk5791 : Packet EdenMoment.prices 5791 Bundle0723.v7 :=
  witness% EdenMoment.prices 5791 Zone723.valid7 Bundle0723.v7
private theorem check5791 : test 5791 Bundle0723.v7 (EdenMoment.prices 5791) pk5791.result = true := by decide +kernel
theorem ok5791 : Done EdenMoment.prices 5791 := ⟨Bundle0723.v7,pk5791,check5791⟩
theorem ready : Complete prices 5788 5792 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5788) (EdenMoment.single ok5789)) (EdenMoment.merge (EdenMoment.single ok5790) (EdenMoment.single ok5791)))
end TiltSeg1447
#print axioms TiltSeg1447.ready
