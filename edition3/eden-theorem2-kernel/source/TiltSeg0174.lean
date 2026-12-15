import TiltDB
import TiltImport
import Zone0087
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0174

private noncomputable def pk696 : Packet EdenMoment.prices 696 Bundle0087.v0 :=
  witness% EdenMoment.prices 696 Zone87.valid0 Bundle0087.v0
private theorem check696 : test 696 Bundle0087.v0 (EdenMoment.prices 696) pk696.result = true := by decide +kernel
theorem ok696 : Done EdenMoment.prices 696 := ⟨Bundle0087.v0,pk696,check696⟩

private noncomputable def pk697 : Packet EdenMoment.prices 697 Bundle0087.v1 :=
  witness% EdenMoment.prices 697 Zone87.valid1 Bundle0087.v1
private theorem check697 : test 697 Bundle0087.v1 (EdenMoment.prices 697) pk697.result = true := by decide +kernel
theorem ok697 : Done EdenMoment.prices 697 := ⟨Bundle0087.v1,pk697,check697⟩

private noncomputable def pk698 : Packet EdenMoment.prices 698 Bundle0087.v2 :=
  witness% EdenMoment.prices 698 Zone87.valid2 Bundle0087.v2
private theorem check698 : test 698 Bundle0087.v2 (EdenMoment.prices 698) pk698.result = true := by decide +kernel
theorem ok698 : Done EdenMoment.prices 698 := ⟨Bundle0087.v2,pk698,check698⟩

private noncomputable def pk699 : Packet EdenMoment.prices 699 Bundle0087.v3 :=
  witness% EdenMoment.prices 699 Zone87.valid3 Bundle0087.v3
private theorem check699 : test 699 Bundle0087.v3 (EdenMoment.prices 699) pk699.result = true := by decide +kernel
theorem ok699 : Done EdenMoment.prices 699 := ⟨Bundle0087.v3,pk699,check699⟩
theorem ready : Complete prices 696 700 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok696) (EdenMoment.single ok697)) (EdenMoment.merge (EdenMoment.single ok698) (EdenMoment.single ok699)))
end TiltSeg0174
#print axioms TiltSeg0174.ready
