import TiltDB
import TiltImport
import Zone0344
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0689

private noncomputable def pk2756 : Packet EdenMoment.prices 2756 Bundle0344.v4 :=
  witness% EdenMoment.prices 2756 Zone344.valid4 Bundle0344.v4
private theorem check2756 : test 2756 Bundle0344.v4 (EdenMoment.prices 2756) pk2756.result = true := by decide +kernel
theorem ok2756 : Done EdenMoment.prices 2756 := ⟨Bundle0344.v4,pk2756,check2756⟩

private noncomputable def pk2757 : Packet EdenMoment.prices 2757 Bundle0344.v5 :=
  witness% EdenMoment.prices 2757 Zone344.valid5 Bundle0344.v5
private theorem check2757 : test 2757 Bundle0344.v5 (EdenMoment.prices 2757) pk2757.result = true := by decide +kernel
theorem ok2757 : Done EdenMoment.prices 2757 := ⟨Bundle0344.v5,pk2757,check2757⟩

private noncomputable def pk2758 : Packet EdenMoment.prices 2758 Bundle0344.v6 :=
  witness% EdenMoment.prices 2758 Zone344.valid6 Bundle0344.v6
private theorem check2758 : test 2758 Bundle0344.v6 (EdenMoment.prices 2758) pk2758.result = true := by decide +kernel
theorem ok2758 : Done EdenMoment.prices 2758 := ⟨Bundle0344.v6,pk2758,check2758⟩

private noncomputable def pk2759 : Packet EdenMoment.prices 2759 Bundle0344.v7 :=
  witness% EdenMoment.prices 2759 Zone344.valid7 Bundle0344.v7
private theorem check2759 : test 2759 Bundle0344.v7 (EdenMoment.prices 2759) pk2759.result = true := by decide +kernel
theorem ok2759 : Done EdenMoment.prices 2759 := ⟨Bundle0344.v7,pk2759,check2759⟩
theorem ready : Complete prices 2756 2760 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2756) (EdenMoment.single ok2757)) (EdenMoment.merge (EdenMoment.single ok2758) (EdenMoment.single ok2759)))
end TiltSeg0689
#print axioms TiltSeg0689.ready
