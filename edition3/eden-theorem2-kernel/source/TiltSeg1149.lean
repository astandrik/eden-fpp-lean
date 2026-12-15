import TiltDB
import TiltImport
import Zone0574
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1149

private noncomputable def pk4596 : Packet EdenMoment.prices 4596 Bundle0574.v4 :=
  witness% EdenMoment.prices 4596 Zone574.valid4 Bundle0574.v4
private theorem check4596 : test 4596 Bundle0574.v4 (EdenMoment.prices 4596) pk4596.result = true := by decide +kernel
theorem ok4596 : Done EdenMoment.prices 4596 := ⟨Bundle0574.v4,pk4596,check4596⟩

private noncomputable def pk4597 : Packet EdenMoment.prices 4597 Bundle0574.v5 :=
  witness% EdenMoment.prices 4597 Zone574.valid5 Bundle0574.v5
private theorem check4597 : test 4597 Bundle0574.v5 (EdenMoment.prices 4597) pk4597.result = true := by decide +kernel
theorem ok4597 : Done EdenMoment.prices 4597 := ⟨Bundle0574.v5,pk4597,check4597⟩

private noncomputable def pk4598 : Packet EdenMoment.prices 4598 Bundle0574.v6 :=
  witness% EdenMoment.prices 4598 Zone574.valid6 Bundle0574.v6
private theorem check4598 : test 4598 Bundle0574.v6 (EdenMoment.prices 4598) pk4598.result = true := by decide +kernel
theorem ok4598 : Done EdenMoment.prices 4598 := ⟨Bundle0574.v6,pk4598,check4598⟩

private noncomputable def pk4599 : Packet EdenMoment.prices 4599 Bundle0574.v7 :=
  witness% EdenMoment.prices 4599 Zone574.valid7 Bundle0574.v7
private theorem check4599 : test 4599 Bundle0574.v7 (EdenMoment.prices 4599) pk4599.result = true := by decide +kernel
theorem ok4599 : Done EdenMoment.prices 4599 := ⟨Bundle0574.v7,pk4599,check4599⟩
theorem ready : Complete prices 4596 4600 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4596) (EdenMoment.single ok4597)) (EdenMoment.merge (EdenMoment.single ok4598) (EdenMoment.single ok4599)))
end TiltSeg1149
#print axioms TiltSeg1149.ready
