import TiltDB
import TiltImport
import Zone0587
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1174

private noncomputable def pk4696 : Packet EdenMoment.prices 4696 Bundle0587.v0 :=
  witness% EdenMoment.prices 4696 Zone587.valid0 Bundle0587.v0
private theorem check4696 : test 4696 Bundle0587.v0 (EdenMoment.prices 4696) pk4696.result = true := by decide +kernel
theorem ok4696 : Done EdenMoment.prices 4696 := ⟨Bundle0587.v0,pk4696,check4696⟩

private noncomputable def pk4697 : Packet EdenMoment.prices 4697 Bundle0587.v1 :=
  witness% EdenMoment.prices 4697 Zone587.valid1 Bundle0587.v1
private theorem check4697 : test 4697 Bundle0587.v1 (EdenMoment.prices 4697) pk4697.result = true := by decide +kernel
theorem ok4697 : Done EdenMoment.prices 4697 := ⟨Bundle0587.v1,pk4697,check4697⟩

private noncomputable def pk4698 : Packet EdenMoment.prices 4698 Bundle0587.v2 :=
  witness% EdenMoment.prices 4698 Zone587.valid2 Bundle0587.v2
private theorem check4698 : test 4698 Bundle0587.v2 (EdenMoment.prices 4698) pk4698.result = true := by decide +kernel
theorem ok4698 : Done EdenMoment.prices 4698 := ⟨Bundle0587.v2,pk4698,check4698⟩

private noncomputable def pk4699 : Packet EdenMoment.prices 4699 Bundle0587.v3 :=
  witness% EdenMoment.prices 4699 Zone587.valid3 Bundle0587.v3
private theorem check4699 : test 4699 Bundle0587.v3 (EdenMoment.prices 4699) pk4699.result = true := by decide +kernel
theorem ok4699 : Done EdenMoment.prices 4699 := ⟨Bundle0587.v3,pk4699,check4699⟩
theorem ready : Complete prices 4696 4700 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4696) (EdenMoment.single ok4697)) (EdenMoment.merge (EdenMoment.single ok4698) (EdenMoment.single ok4699)))
end TiltSeg1174
#print axioms TiltSeg1174.ready
