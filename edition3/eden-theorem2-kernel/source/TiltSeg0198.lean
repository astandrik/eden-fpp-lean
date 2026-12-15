import TiltDB
import TiltImport
import Zone0099
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0198

private noncomputable def pk792 : Packet EdenMoment.prices 792 Bundle0099.v0 :=
  witness% EdenMoment.prices 792 Zone99.valid0 Bundle0099.v0
private theorem check792 : test 792 Bundle0099.v0 (EdenMoment.prices 792) pk792.result = true := by decide +kernel
theorem ok792 : Done EdenMoment.prices 792 := ⟨Bundle0099.v0,pk792,check792⟩

private noncomputable def pk793 : Packet EdenMoment.prices 793 Bundle0099.v1 :=
  witness% EdenMoment.prices 793 Zone99.valid1 Bundle0099.v1
private theorem check793 : test 793 Bundle0099.v1 (EdenMoment.prices 793) pk793.result = true := by decide +kernel
theorem ok793 : Done EdenMoment.prices 793 := ⟨Bundle0099.v1,pk793,check793⟩

private noncomputable def pk794 : Packet EdenMoment.prices 794 Bundle0099.v2 :=
  witness% EdenMoment.prices 794 Zone99.valid2 Bundle0099.v2
private theorem check794 : test 794 Bundle0099.v2 (EdenMoment.prices 794) pk794.result = true := by decide +kernel
theorem ok794 : Done EdenMoment.prices 794 := ⟨Bundle0099.v2,pk794,check794⟩

private noncomputable def pk795 : Packet EdenMoment.prices 795 Bundle0099.v3 :=
  witness% EdenMoment.prices 795 Zone99.valid3 Bundle0099.v3
private theorem check795 : test 795 Bundle0099.v3 (EdenMoment.prices 795) pk795.result = true := by decide +kernel
theorem ok795 : Done EdenMoment.prices 795 := ⟨Bundle0099.v3,pk795,check795⟩
theorem ready : Complete prices 792 796 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok792) (EdenMoment.single ok793)) (EdenMoment.merge (EdenMoment.single ok794) (EdenMoment.single ok795)))
end TiltSeg0198
#print axioms TiltSeg0198.ready
