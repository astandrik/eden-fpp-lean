import TiltDB
import TiltImport
import Zone0347
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0694

private noncomputable def pk2776 : Packet EdenMoment.prices 2776 Bundle0347.v0 :=
  witness% EdenMoment.prices 2776 Zone347.valid0 Bundle0347.v0
private theorem check2776 : test 2776 Bundle0347.v0 (EdenMoment.prices 2776) pk2776.result = true := by decide +kernel
theorem ok2776 : Done EdenMoment.prices 2776 := ⟨Bundle0347.v0,pk2776,check2776⟩

private noncomputable def pk2777 : Packet EdenMoment.prices 2777 Bundle0347.v1 :=
  witness% EdenMoment.prices 2777 Zone347.valid1 Bundle0347.v1
private theorem check2777 : test 2777 Bundle0347.v1 (EdenMoment.prices 2777) pk2777.result = true := by decide +kernel
theorem ok2777 : Done EdenMoment.prices 2777 := ⟨Bundle0347.v1,pk2777,check2777⟩

private noncomputable def pk2778 : Packet EdenMoment.prices 2778 Bundle0347.v2 :=
  witness% EdenMoment.prices 2778 Zone347.valid2 Bundle0347.v2
private theorem check2778 : test 2778 Bundle0347.v2 (EdenMoment.prices 2778) pk2778.result = true := by decide +kernel
theorem ok2778 : Done EdenMoment.prices 2778 := ⟨Bundle0347.v2,pk2778,check2778⟩

private noncomputable def pk2779 : Packet EdenMoment.prices 2779 Bundle0347.v3 :=
  witness% EdenMoment.prices 2779 Zone347.valid3 Bundle0347.v3
private theorem check2779 : test 2779 Bundle0347.v3 (EdenMoment.prices 2779) pk2779.result = true := by decide +kernel
theorem ok2779 : Done EdenMoment.prices 2779 := ⟨Bundle0347.v3,pk2779,check2779⟩
theorem ready : Complete prices 2776 2780 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2776) (EdenMoment.single ok2777)) (EdenMoment.merge (EdenMoment.single ok2778) (EdenMoment.single ok2779)))
end TiltSeg0694
#print axioms TiltSeg0694.ready
