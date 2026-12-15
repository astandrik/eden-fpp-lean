import TiltDB
import TiltImport
import Zone0721
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1443

private noncomputable def pk5772 : Packet EdenMoment.prices 5772 Bundle0721.v4 :=
  witness% EdenMoment.prices 5772 Zone721.valid4 Bundle0721.v4
private theorem check5772 : test 5772 Bundle0721.v4 (EdenMoment.prices 5772) pk5772.result = true := by decide +kernel
theorem ok5772 : Done EdenMoment.prices 5772 := ⟨Bundle0721.v4,pk5772,check5772⟩

private noncomputable def pk5773 : Packet EdenMoment.prices 5773 Bundle0721.v5 :=
  witness% EdenMoment.prices 5773 Zone721.valid5 Bundle0721.v5
private theorem check5773 : test 5773 Bundle0721.v5 (EdenMoment.prices 5773) pk5773.result = true := by decide +kernel
theorem ok5773 : Done EdenMoment.prices 5773 := ⟨Bundle0721.v5,pk5773,check5773⟩

private noncomputable def pk5774 : Packet EdenMoment.prices 5774 Bundle0721.v6 :=
  witness% EdenMoment.prices 5774 Zone721.valid6 Bundle0721.v6
private theorem check5774 : test 5774 Bundle0721.v6 (EdenMoment.prices 5774) pk5774.result = true := by decide +kernel
theorem ok5774 : Done EdenMoment.prices 5774 := ⟨Bundle0721.v6,pk5774,check5774⟩

private noncomputable def pk5775 : Packet EdenMoment.prices 5775 Bundle0721.v7 :=
  witness% EdenMoment.prices 5775 Zone721.valid7 Bundle0721.v7
private theorem check5775 : test 5775 Bundle0721.v7 (EdenMoment.prices 5775) pk5775.result = true := by decide +kernel
theorem ok5775 : Done EdenMoment.prices 5775 := ⟨Bundle0721.v7,pk5775,check5775⟩
theorem ready : Complete prices 5772 5776 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5772) (EdenMoment.single ok5773)) (EdenMoment.merge (EdenMoment.single ok5774) (EdenMoment.single ok5775)))
end TiltSeg1443
#print axioms TiltSeg1443.ready
