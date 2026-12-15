import TiltDB
import TiltImport
import Zone0592
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1184

private noncomputable def pk4736 : Packet EdenMoment.prices 4736 Bundle0592.v0 :=
  witness% EdenMoment.prices 4736 Zone592.valid0 Bundle0592.v0
private theorem check4736 : test 4736 Bundle0592.v0 (EdenMoment.prices 4736) pk4736.result = true := by decide +kernel
theorem ok4736 : Done EdenMoment.prices 4736 := ⟨Bundle0592.v0,pk4736,check4736⟩

private noncomputable def pk4737 : Packet EdenMoment.prices 4737 Bundle0592.v1 :=
  witness% EdenMoment.prices 4737 Zone592.valid1 Bundle0592.v1
private theorem check4737 : test 4737 Bundle0592.v1 (EdenMoment.prices 4737) pk4737.result = true := by decide +kernel
theorem ok4737 : Done EdenMoment.prices 4737 := ⟨Bundle0592.v1,pk4737,check4737⟩

private noncomputable def pk4738 : Packet EdenMoment.prices 4738 Bundle0592.v2 :=
  witness% EdenMoment.prices 4738 Zone592.valid2 Bundle0592.v2
private theorem check4738 : test 4738 Bundle0592.v2 (EdenMoment.prices 4738) pk4738.result = true := by decide +kernel
theorem ok4738 : Done EdenMoment.prices 4738 := ⟨Bundle0592.v2,pk4738,check4738⟩

private noncomputable def pk4739 : Packet EdenMoment.prices 4739 Bundle0592.v3 :=
  witness% EdenMoment.prices 4739 Zone592.valid3 Bundle0592.v3
private theorem check4739 : test 4739 Bundle0592.v3 (EdenMoment.prices 4739) pk4739.result = true := by decide +kernel
theorem ok4739 : Done EdenMoment.prices 4739 := ⟨Bundle0592.v3,pk4739,check4739⟩
theorem ready : Complete prices 4736 4740 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4736) (EdenMoment.single ok4737)) (EdenMoment.merge (EdenMoment.single ok4738) (EdenMoment.single ok4739)))
end TiltSeg1184
#print axioms TiltSeg1184.ready
