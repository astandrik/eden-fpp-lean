import TiltDB
import TiltImport
import Zone0586
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1172

private noncomputable def pk4688 : Packet EdenMoment.prices 4688 Bundle0586.v0 :=
  witness% EdenMoment.prices 4688 Zone586.valid0 Bundle0586.v0
private theorem check4688 : test 4688 Bundle0586.v0 (EdenMoment.prices 4688) pk4688.result = true := by decide +kernel
theorem ok4688 : Done EdenMoment.prices 4688 := ⟨Bundle0586.v0,pk4688,check4688⟩

private noncomputable def pk4689 : Packet EdenMoment.prices 4689 Bundle0586.v1 :=
  witness% EdenMoment.prices 4689 Zone586.valid1 Bundle0586.v1
private theorem check4689 : test 4689 Bundle0586.v1 (EdenMoment.prices 4689) pk4689.result = true := by decide +kernel
theorem ok4689 : Done EdenMoment.prices 4689 := ⟨Bundle0586.v1,pk4689,check4689⟩

private noncomputable def pk4690 : Packet EdenMoment.prices 4690 Bundle0586.v2 :=
  witness% EdenMoment.prices 4690 Zone586.valid2 Bundle0586.v2
private theorem check4690 : test 4690 Bundle0586.v2 (EdenMoment.prices 4690) pk4690.result = true := by decide +kernel
theorem ok4690 : Done EdenMoment.prices 4690 := ⟨Bundle0586.v2,pk4690,check4690⟩

private noncomputable def pk4691 : Packet EdenMoment.prices 4691 Bundle0586.v3 :=
  witness% EdenMoment.prices 4691 Zone586.valid3 Bundle0586.v3
private theorem check4691 : test 4691 Bundle0586.v3 (EdenMoment.prices 4691) pk4691.result = true := by decide +kernel
theorem ok4691 : Done EdenMoment.prices 4691 := ⟨Bundle0586.v3,pk4691,check4691⟩
theorem ready : Complete prices 4688 4692 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4688) (EdenMoment.single ok4689)) (EdenMoment.merge (EdenMoment.single ok4690) (EdenMoment.single ok4691)))
end TiltSeg1172
#print axioms TiltSeg1172.ready
