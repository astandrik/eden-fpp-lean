import TiltDB
import TiltImport
import Zone0732
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1464

private noncomputable def pk5856 : Packet EdenMoment.prices 5856 Bundle0732.v0 :=
  witness% EdenMoment.prices 5856 Zone732.valid0 Bundle0732.v0
private theorem check5856 : test 5856 Bundle0732.v0 (EdenMoment.prices 5856) pk5856.result = true := by decide +kernel
theorem ok5856 : Done EdenMoment.prices 5856 := ⟨Bundle0732.v0,pk5856,check5856⟩

private noncomputable def pk5857 : Packet EdenMoment.prices 5857 Bundle0732.v1 :=
  witness% EdenMoment.prices 5857 Zone732.valid1 Bundle0732.v1
private theorem check5857 : test 5857 Bundle0732.v1 (EdenMoment.prices 5857) pk5857.result = true := by decide +kernel
theorem ok5857 : Done EdenMoment.prices 5857 := ⟨Bundle0732.v1,pk5857,check5857⟩

private noncomputable def pk5858 : Packet EdenMoment.prices 5858 Bundle0732.v2 :=
  witness% EdenMoment.prices 5858 Zone732.valid2 Bundle0732.v2
private theorem check5858 : test 5858 Bundle0732.v2 (EdenMoment.prices 5858) pk5858.result = true := by decide +kernel
theorem ok5858 : Done EdenMoment.prices 5858 := ⟨Bundle0732.v2,pk5858,check5858⟩

private noncomputable def pk5859 : Packet EdenMoment.prices 5859 Bundle0732.v3 :=
  witness% EdenMoment.prices 5859 Zone732.valid3 Bundle0732.v3
private theorem check5859 : test 5859 Bundle0732.v3 (EdenMoment.prices 5859) pk5859.result = true := by decide +kernel
theorem ok5859 : Done EdenMoment.prices 5859 := ⟨Bundle0732.v3,pk5859,check5859⟩
theorem ready : Complete prices 5856 5860 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5856) (EdenMoment.single ok5857)) (EdenMoment.merge (EdenMoment.single ok5858) (EdenMoment.single ok5859)))
end TiltSeg1464
#print axioms TiltSeg1464.ready
