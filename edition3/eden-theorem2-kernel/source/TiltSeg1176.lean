import TiltDB
import TiltImport
import Zone0588
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1176

private noncomputable def pk4704 : Packet EdenMoment.prices 4704 Bundle0588.v0 :=
  witness% EdenMoment.prices 4704 Zone588.valid0 Bundle0588.v0
private theorem check4704 : test 4704 Bundle0588.v0 (EdenMoment.prices 4704) pk4704.result = true := by decide +kernel
theorem ok4704 : Done EdenMoment.prices 4704 := ⟨Bundle0588.v0,pk4704,check4704⟩

private noncomputable def pk4705 : Packet EdenMoment.prices 4705 Bundle0588.v1 :=
  witness% EdenMoment.prices 4705 Zone588.valid1 Bundle0588.v1
private theorem check4705 : test 4705 Bundle0588.v1 (EdenMoment.prices 4705) pk4705.result = true := by decide +kernel
theorem ok4705 : Done EdenMoment.prices 4705 := ⟨Bundle0588.v1,pk4705,check4705⟩

private noncomputable def pk4706 : Packet EdenMoment.prices 4706 Bundle0588.v2 :=
  witness% EdenMoment.prices 4706 Zone588.valid2 Bundle0588.v2
private theorem check4706 : test 4706 Bundle0588.v2 (EdenMoment.prices 4706) pk4706.result = true := by decide +kernel
theorem ok4706 : Done EdenMoment.prices 4706 := ⟨Bundle0588.v2,pk4706,check4706⟩

private noncomputable def pk4707 : Packet EdenMoment.prices 4707 Bundle0588.v3 :=
  witness% EdenMoment.prices 4707 Zone588.valid3 Bundle0588.v3
private theorem check4707 : test 4707 Bundle0588.v3 (EdenMoment.prices 4707) pk4707.result = true := by decide +kernel
theorem ok4707 : Done EdenMoment.prices 4707 := ⟨Bundle0588.v3,pk4707,check4707⟩
theorem ready : Complete prices 4704 4708 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4704) (EdenMoment.single ok4705)) (EdenMoment.merge (EdenMoment.single ok4706) (EdenMoment.single ok4707)))
end TiltSeg1176
#print axioms TiltSeg1176.ready
