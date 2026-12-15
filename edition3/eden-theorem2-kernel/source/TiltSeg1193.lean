import TiltDB
import TiltImport
import Zone0596
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1193

private noncomputable def pk4772 : Packet EdenMoment.prices 4772 Bundle0596.v4 :=
  witness% EdenMoment.prices 4772 Zone596.valid4 Bundle0596.v4
private theorem check4772 : test 4772 Bundle0596.v4 (EdenMoment.prices 4772) pk4772.result = true := by decide +kernel
theorem ok4772 : Done EdenMoment.prices 4772 := ⟨Bundle0596.v4,pk4772,check4772⟩

private noncomputable def pk4773 : Packet EdenMoment.prices 4773 Bundle0596.v5 :=
  witness% EdenMoment.prices 4773 Zone596.valid5 Bundle0596.v5
private theorem check4773 : test 4773 Bundle0596.v5 (EdenMoment.prices 4773) pk4773.result = true := by decide +kernel
theorem ok4773 : Done EdenMoment.prices 4773 := ⟨Bundle0596.v5,pk4773,check4773⟩

private noncomputable def pk4774 : Packet EdenMoment.prices 4774 Bundle0596.v6 :=
  witness% EdenMoment.prices 4774 Zone596.valid6 Bundle0596.v6
private theorem check4774 : test 4774 Bundle0596.v6 (EdenMoment.prices 4774) pk4774.result = true := by decide +kernel
theorem ok4774 : Done EdenMoment.prices 4774 := ⟨Bundle0596.v6,pk4774,check4774⟩

private noncomputable def pk4775 : Packet EdenMoment.prices 4775 Bundle0596.v7 :=
  witness% EdenMoment.prices 4775 Zone596.valid7 Bundle0596.v7
private theorem check4775 : test 4775 Bundle0596.v7 (EdenMoment.prices 4775) pk4775.result = true := by decide +kernel
theorem ok4775 : Done EdenMoment.prices 4775 := ⟨Bundle0596.v7,pk4775,check4775⟩
theorem ready : Complete prices 4772 4776 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4772) (EdenMoment.single ok4773)) (EdenMoment.merge (EdenMoment.single ok4774) (EdenMoment.single ok4775)))
end TiltSeg1193
#print axioms TiltSeg1193.ready
