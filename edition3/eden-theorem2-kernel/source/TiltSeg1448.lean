import TiltDB
import TiltImport
import Zone0724
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1448

private noncomputable def pk5792 : Packet EdenMoment.prices 5792 Bundle0724.v0 :=
  witness% EdenMoment.prices 5792 Zone724.valid0 Bundle0724.v0
private theorem check5792 : test 5792 Bundle0724.v0 (EdenMoment.prices 5792) pk5792.result = true := by decide +kernel
theorem ok5792 : Done EdenMoment.prices 5792 := ⟨Bundle0724.v0,pk5792,check5792⟩

private noncomputable def pk5793 : Packet EdenMoment.prices 5793 Bundle0724.v1 :=
  witness% EdenMoment.prices 5793 Zone724.valid1 Bundle0724.v1
private theorem check5793 : test 5793 Bundle0724.v1 (EdenMoment.prices 5793) pk5793.result = true := by decide +kernel
theorem ok5793 : Done EdenMoment.prices 5793 := ⟨Bundle0724.v1,pk5793,check5793⟩

private noncomputable def pk5794 : Packet EdenMoment.prices 5794 Bundle0724.v2 :=
  witness% EdenMoment.prices 5794 Zone724.valid2 Bundle0724.v2
private theorem check5794 : test 5794 Bundle0724.v2 (EdenMoment.prices 5794) pk5794.result = true := by decide +kernel
theorem ok5794 : Done EdenMoment.prices 5794 := ⟨Bundle0724.v2,pk5794,check5794⟩

private noncomputable def pk5795 : Packet EdenMoment.prices 5795 Bundle0724.v3 :=
  witness% EdenMoment.prices 5795 Zone724.valid3 Bundle0724.v3
private theorem check5795 : test 5795 Bundle0724.v3 (EdenMoment.prices 5795) pk5795.result = true := by decide +kernel
theorem ok5795 : Done EdenMoment.prices 5795 := ⟨Bundle0724.v3,pk5795,check5795⟩
theorem ready : Complete prices 5792 5796 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5792) (EdenMoment.single ok5793)) (EdenMoment.merge (EdenMoment.single ok5794) (EdenMoment.single ok5795)))
end TiltSeg1448
#print axioms TiltSeg1448.ready
