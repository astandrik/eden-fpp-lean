import TiltDB
import TiltImport
import Zone0338
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0676

private noncomputable def pk2704 : Packet EdenMoment.prices 2704 Bundle0338.v0 :=
  witness% EdenMoment.prices 2704 Zone338.valid0 Bundle0338.v0
private theorem check2704 : test 2704 Bundle0338.v0 (EdenMoment.prices 2704) pk2704.result = true := by decide +kernel
theorem ok2704 : Done EdenMoment.prices 2704 := ⟨Bundle0338.v0,pk2704,check2704⟩

private noncomputable def pk2705 : Packet EdenMoment.prices 2705 Bundle0338.v1 :=
  witness% EdenMoment.prices 2705 Zone338.valid1 Bundle0338.v1
private theorem check2705 : test 2705 Bundle0338.v1 (EdenMoment.prices 2705) pk2705.result = true := by decide +kernel
theorem ok2705 : Done EdenMoment.prices 2705 := ⟨Bundle0338.v1,pk2705,check2705⟩

private noncomputable def pk2706 : Packet EdenMoment.prices 2706 Bundle0338.v2 :=
  witness% EdenMoment.prices 2706 Zone338.valid2 Bundle0338.v2
private theorem check2706 : test 2706 Bundle0338.v2 (EdenMoment.prices 2706) pk2706.result = true := by decide +kernel
theorem ok2706 : Done EdenMoment.prices 2706 := ⟨Bundle0338.v2,pk2706,check2706⟩

private noncomputable def pk2707 : Packet EdenMoment.prices 2707 Bundle0338.v3 :=
  witness% EdenMoment.prices 2707 Zone338.valid3 Bundle0338.v3
private theorem check2707 : test 2707 Bundle0338.v3 (EdenMoment.prices 2707) pk2707.result = true := by decide +kernel
theorem ok2707 : Done EdenMoment.prices 2707 := ⟨Bundle0338.v3,pk2707,check2707⟩
theorem ready : Complete prices 2704 2708 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2704) (EdenMoment.single ok2705)) (EdenMoment.merge (EdenMoment.single ok2706) (EdenMoment.single ok2707)))
end TiltSeg0676
#print axioms TiltSeg0676.ready
