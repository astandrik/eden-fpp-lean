import TiltDB
import TiltImport
import Zone0599
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1198

private noncomputable def pk4792 : Packet EdenMoment.prices 4792 Bundle0599.v0 :=
  witness% EdenMoment.prices 4792 Zone599.valid0 Bundle0599.v0
private theorem check4792 : test 4792 Bundle0599.v0 (EdenMoment.prices 4792) pk4792.result = true := by decide +kernel
theorem ok4792 : Done EdenMoment.prices 4792 := ⟨Bundle0599.v0,pk4792,check4792⟩

private noncomputable def pk4793 : Packet EdenMoment.prices 4793 Bundle0599.v1 :=
  witness% EdenMoment.prices 4793 Zone599.valid1 Bundle0599.v1
private theorem check4793 : test 4793 Bundle0599.v1 (EdenMoment.prices 4793) pk4793.result = true := by decide +kernel
theorem ok4793 : Done EdenMoment.prices 4793 := ⟨Bundle0599.v1,pk4793,check4793⟩

private noncomputable def pk4794 : Packet EdenMoment.prices 4794 Bundle0599.v2 :=
  witness% EdenMoment.prices 4794 Zone599.valid2 Bundle0599.v2
private theorem check4794 : test 4794 Bundle0599.v2 (EdenMoment.prices 4794) pk4794.result = true := by decide +kernel
theorem ok4794 : Done EdenMoment.prices 4794 := ⟨Bundle0599.v2,pk4794,check4794⟩

private noncomputable def pk4795 : Packet EdenMoment.prices 4795 Bundle0599.v3 :=
  witness% EdenMoment.prices 4795 Zone599.valid3 Bundle0599.v3
private theorem check4795 : test 4795 Bundle0599.v3 (EdenMoment.prices 4795) pk4795.result = true := by decide +kernel
theorem ok4795 : Done EdenMoment.prices 4795 := ⟨Bundle0599.v3,pk4795,check4795⟩
theorem ready : Complete prices 4792 4796 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4792) (EdenMoment.single ok4793)) (EdenMoment.merge (EdenMoment.single ok4794) (EdenMoment.single ok4795)))
end TiltSeg1198
#print axioms TiltSeg1198.ready
