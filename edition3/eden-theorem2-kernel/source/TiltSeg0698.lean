import TiltDB
import TiltImport
import Zone0349
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0698

private noncomputable def pk2792 : Packet EdenMoment.prices 2792 Bundle0349.v0 :=
  witness% EdenMoment.prices 2792 Zone349.valid0 Bundle0349.v0
private theorem check2792 : test 2792 Bundle0349.v0 (EdenMoment.prices 2792) pk2792.result = true := by decide +kernel
theorem ok2792 : Done EdenMoment.prices 2792 := ⟨Bundle0349.v0,pk2792,check2792⟩

private noncomputable def pk2793 : Packet EdenMoment.prices 2793 Bundle0349.v1 :=
  witness% EdenMoment.prices 2793 Zone349.valid1 Bundle0349.v1
private theorem check2793 : test 2793 Bundle0349.v1 (EdenMoment.prices 2793) pk2793.result = true := by decide +kernel
theorem ok2793 : Done EdenMoment.prices 2793 := ⟨Bundle0349.v1,pk2793,check2793⟩

private noncomputable def pk2794 : Packet EdenMoment.prices 2794 Bundle0349.v2 :=
  witness% EdenMoment.prices 2794 Zone349.valid2 Bundle0349.v2
private theorem check2794 : test 2794 Bundle0349.v2 (EdenMoment.prices 2794) pk2794.result = true := by decide +kernel
theorem ok2794 : Done EdenMoment.prices 2794 := ⟨Bundle0349.v2,pk2794,check2794⟩

private noncomputable def pk2795 : Packet EdenMoment.prices 2795 Bundle0349.v3 :=
  witness% EdenMoment.prices 2795 Zone349.valid3 Bundle0349.v3
private theorem check2795 : test 2795 Bundle0349.v3 (EdenMoment.prices 2795) pk2795.result = true := by decide +kernel
theorem ok2795 : Done EdenMoment.prices 2795 := ⟨Bundle0349.v3,pk2795,check2795⟩
theorem ready : Complete prices 2792 2796 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2792) (EdenMoment.single ok2793)) (EdenMoment.merge (EdenMoment.single ok2794) (EdenMoment.single ok2795)))
end TiltSeg0698
#print axioms TiltSeg0698.ready
