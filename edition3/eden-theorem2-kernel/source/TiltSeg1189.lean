import TiltDB
import TiltImport
import Zone0594
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1189

private noncomputable def pk4756 : Packet EdenMoment.prices 4756 Bundle0594.v4 :=
  witness% EdenMoment.prices 4756 Zone594.valid4 Bundle0594.v4
private theorem check4756 : test 4756 Bundle0594.v4 (EdenMoment.prices 4756) pk4756.result = true := by decide +kernel
theorem ok4756 : Done EdenMoment.prices 4756 := ⟨Bundle0594.v4,pk4756,check4756⟩

private noncomputable def pk4757 : Packet EdenMoment.prices 4757 Bundle0594.v5 :=
  witness% EdenMoment.prices 4757 Zone594.valid5 Bundle0594.v5
private theorem check4757 : test 4757 Bundle0594.v5 (EdenMoment.prices 4757) pk4757.result = true := by decide +kernel
theorem ok4757 : Done EdenMoment.prices 4757 := ⟨Bundle0594.v5,pk4757,check4757⟩

private noncomputable def pk4758 : Packet EdenMoment.prices 4758 Bundle0594.v6 :=
  witness% EdenMoment.prices 4758 Zone594.valid6 Bundle0594.v6
private theorem check4758 : test 4758 Bundle0594.v6 (EdenMoment.prices 4758) pk4758.result = true := by decide +kernel
theorem ok4758 : Done EdenMoment.prices 4758 := ⟨Bundle0594.v6,pk4758,check4758⟩

private noncomputable def pk4759 : Packet EdenMoment.prices 4759 Bundle0594.v7 :=
  witness% EdenMoment.prices 4759 Zone594.valid7 Bundle0594.v7
private theorem check4759 : test 4759 Bundle0594.v7 (EdenMoment.prices 4759) pk4759.result = true := by decide +kernel
theorem ok4759 : Done EdenMoment.prices 4759 := ⟨Bundle0594.v7,pk4759,check4759⟩
theorem ready : Complete prices 4756 4760 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4756) (EdenMoment.single ok4757)) (EdenMoment.merge (EdenMoment.single ok4758) (EdenMoment.single ok4759)))
end TiltSeg1189
#print axioms TiltSeg1189.ready
