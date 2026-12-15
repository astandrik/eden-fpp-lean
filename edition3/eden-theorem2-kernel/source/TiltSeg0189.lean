import TiltDB
import TiltImport
import Zone0094
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0189

private noncomputable def pk756 : Packet EdenMoment.prices 756 Bundle0094.v4 :=
  witness% EdenMoment.prices 756 Zone94.valid4 Bundle0094.v4
private theorem check756 : test 756 Bundle0094.v4 (EdenMoment.prices 756) pk756.result = true := by decide +kernel
theorem ok756 : Done EdenMoment.prices 756 := ⟨Bundle0094.v4,pk756,check756⟩

private noncomputable def pk757 : Packet EdenMoment.prices 757 Bundle0094.v5 :=
  witness% EdenMoment.prices 757 Zone94.valid5 Bundle0094.v5
private theorem check757 : test 757 Bundle0094.v5 (EdenMoment.prices 757) pk757.result = true := by decide +kernel
theorem ok757 : Done EdenMoment.prices 757 := ⟨Bundle0094.v5,pk757,check757⟩

private noncomputable def pk758 : Packet EdenMoment.prices 758 Bundle0094.v6 :=
  witness% EdenMoment.prices 758 Zone94.valid6 Bundle0094.v6
private theorem check758 : test 758 Bundle0094.v6 (EdenMoment.prices 758) pk758.result = true := by decide +kernel
theorem ok758 : Done EdenMoment.prices 758 := ⟨Bundle0094.v6,pk758,check758⟩

private noncomputable def pk759 : Packet EdenMoment.prices 759 Bundle0094.v7 :=
  witness% EdenMoment.prices 759 Zone94.valid7 Bundle0094.v7
private theorem check759 : test 759 Bundle0094.v7 (EdenMoment.prices 759) pk759.result = true := by decide +kernel
theorem ok759 : Done EdenMoment.prices 759 := ⟨Bundle0094.v7,pk759,check759⟩
theorem ready : Complete prices 756 760 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok756) (EdenMoment.single ok757)) (EdenMoment.merge (EdenMoment.single ok758) (EdenMoment.single ok759)))
end TiltSeg0189
#print axioms TiltSeg0189.ready
