import TiltDB
import TiltImport
import Zone0589
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1178

private noncomputable def pk4712 : Packet EdenMoment.prices 4712 Bundle0589.v0 :=
  witness% EdenMoment.prices 4712 Zone589.valid0 Bundle0589.v0
private theorem check4712 : test 4712 Bundle0589.v0 (EdenMoment.prices 4712) pk4712.result = true := by decide +kernel
theorem ok4712 : Done EdenMoment.prices 4712 := ⟨Bundle0589.v0,pk4712,check4712⟩

private noncomputable def pk4713 : Packet EdenMoment.prices 4713 Bundle0589.v1 :=
  witness% EdenMoment.prices 4713 Zone589.valid1 Bundle0589.v1
private theorem check4713 : test 4713 Bundle0589.v1 (EdenMoment.prices 4713) pk4713.result = true := by decide +kernel
theorem ok4713 : Done EdenMoment.prices 4713 := ⟨Bundle0589.v1,pk4713,check4713⟩

private noncomputable def pk4714 : Packet EdenMoment.prices 4714 Bundle0589.v2 :=
  witness% EdenMoment.prices 4714 Zone589.valid2 Bundle0589.v2
private theorem check4714 : test 4714 Bundle0589.v2 (EdenMoment.prices 4714) pk4714.result = true := by decide +kernel
theorem ok4714 : Done EdenMoment.prices 4714 := ⟨Bundle0589.v2,pk4714,check4714⟩

private noncomputable def pk4715 : Packet EdenMoment.prices 4715 Bundle0589.v3 :=
  witness% EdenMoment.prices 4715 Zone589.valid3 Bundle0589.v3
private theorem check4715 : test 4715 Bundle0589.v3 (EdenMoment.prices 4715) pk4715.result = true := by decide +kernel
theorem ok4715 : Done EdenMoment.prices 4715 := ⟨Bundle0589.v3,pk4715,check4715⟩
theorem ready : Complete prices 4712 4716 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4712) (EdenMoment.single ok4713)) (EdenMoment.merge (EdenMoment.single ok4714) (EdenMoment.single ok4715)))
end TiltSeg1178
#print axioms TiltSeg1178.ready
