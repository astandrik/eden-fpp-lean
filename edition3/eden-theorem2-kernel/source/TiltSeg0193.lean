import TiltDB
import TiltImport
import Zone0096
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0193

private noncomputable def pk772 : Packet EdenMoment.prices 772 Bundle0096.v4 :=
  witness% EdenMoment.prices 772 Zone96.valid4 Bundle0096.v4
private theorem check772 : test 772 Bundle0096.v4 (EdenMoment.prices 772) pk772.result = true := by decide +kernel
theorem ok772 : Done EdenMoment.prices 772 := ⟨Bundle0096.v4,pk772,check772⟩

private noncomputable def pk773 : Packet EdenMoment.prices 773 Bundle0096.v5 :=
  witness% EdenMoment.prices 773 Zone96.valid5 Bundle0096.v5
private theorem check773 : test 773 Bundle0096.v5 (EdenMoment.prices 773) pk773.result = true := by decide +kernel
theorem ok773 : Done EdenMoment.prices 773 := ⟨Bundle0096.v5,pk773,check773⟩

private noncomputable def pk774 : Packet EdenMoment.prices 774 Bundle0096.v6 :=
  witness% EdenMoment.prices 774 Zone96.valid6 Bundle0096.v6
private theorem check774 : test 774 Bundle0096.v6 (EdenMoment.prices 774) pk774.result = true := by decide +kernel
theorem ok774 : Done EdenMoment.prices 774 := ⟨Bundle0096.v6,pk774,check774⟩

private noncomputable def pk775 : Packet EdenMoment.prices 775 Bundle0096.v7 :=
  witness% EdenMoment.prices 775 Zone96.valid7 Bundle0096.v7
private theorem check775 : test 775 Bundle0096.v7 (EdenMoment.prices 775) pk775.result = true := by decide +kernel
theorem ok775 : Done EdenMoment.prices 775 := ⟨Bundle0096.v7,pk775,check775⟩
theorem ready : Complete prices 772 776 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok772) (EdenMoment.single ok773)) (EdenMoment.merge (EdenMoment.single ok774) (EdenMoment.single ok775)))
end TiltSeg0193
#print axioms TiltSeg0193.ready
