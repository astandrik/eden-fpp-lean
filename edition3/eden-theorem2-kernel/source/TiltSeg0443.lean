import TiltDB
import TiltImport
import Zone0221
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0443

private noncomputable def pk1772 : Packet EdenMoment.prices 1772 Bundle0221.v4 :=
  witness% EdenMoment.prices 1772 Zone221.valid4 Bundle0221.v4
private theorem check1772 : test 1772 Bundle0221.v4 (EdenMoment.prices 1772) pk1772.result = true := by decide +kernel
theorem ok1772 : Done EdenMoment.prices 1772 := ⟨Bundle0221.v4,pk1772,check1772⟩

private noncomputable def pk1773 : Packet EdenMoment.prices 1773 Bundle0221.v5 :=
  witness% EdenMoment.prices 1773 Zone221.valid5 Bundle0221.v5
private theorem check1773 : test 1773 Bundle0221.v5 (EdenMoment.prices 1773) pk1773.result = true := by decide +kernel
theorem ok1773 : Done EdenMoment.prices 1773 := ⟨Bundle0221.v5,pk1773,check1773⟩

private noncomputable def pk1774 : Packet EdenMoment.prices 1774 Bundle0221.v6 :=
  witness% EdenMoment.prices 1774 Zone221.valid6 Bundle0221.v6
private theorem check1774 : test 1774 Bundle0221.v6 (EdenMoment.prices 1774) pk1774.result = true := by decide +kernel
theorem ok1774 : Done EdenMoment.prices 1774 := ⟨Bundle0221.v6,pk1774,check1774⟩

private noncomputable def pk1775 : Packet EdenMoment.prices 1775 Bundle0221.v7 :=
  witness% EdenMoment.prices 1775 Zone221.valid7 Bundle0221.v7
private theorem check1775 : test 1775 Bundle0221.v7 (EdenMoment.prices 1775) pk1775.result = true := by decide +kernel
theorem ok1775 : Done EdenMoment.prices 1775 := ⟨Bundle0221.v7,pk1775,check1775⟩
theorem ready : Complete prices 1772 1776 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1772) (EdenMoment.single ok1773)) (EdenMoment.merge (EdenMoment.single ok1774) (EdenMoment.single ok1775)))
end TiltSeg0443
#print axioms TiltSeg0443.ready
