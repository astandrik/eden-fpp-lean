import TiltDB
import TiltImport
import Zone0590
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1181

private noncomputable def pk4724 : Packet EdenMoment.prices 4724 Bundle0590.v4 :=
  witness% EdenMoment.prices 4724 Zone590.valid4 Bundle0590.v4
private theorem check4724 : test 4724 Bundle0590.v4 (EdenMoment.prices 4724) pk4724.result = true := by decide +kernel
theorem ok4724 : Done EdenMoment.prices 4724 := ⟨Bundle0590.v4,pk4724,check4724⟩

private noncomputable def pk4725 : Packet EdenMoment.prices 4725 Bundle0590.v5 :=
  witness% EdenMoment.prices 4725 Zone590.valid5 Bundle0590.v5
private theorem check4725 : test 4725 Bundle0590.v5 (EdenMoment.prices 4725) pk4725.result = true := by decide +kernel
theorem ok4725 : Done EdenMoment.prices 4725 := ⟨Bundle0590.v5,pk4725,check4725⟩

private noncomputable def pk4726 : Packet EdenMoment.prices 4726 Bundle0590.v6 :=
  witness% EdenMoment.prices 4726 Zone590.valid6 Bundle0590.v6
private theorem check4726 : test 4726 Bundle0590.v6 (EdenMoment.prices 4726) pk4726.result = true := by decide +kernel
theorem ok4726 : Done EdenMoment.prices 4726 := ⟨Bundle0590.v6,pk4726,check4726⟩

private noncomputable def pk4727 : Packet EdenMoment.prices 4727 Bundle0590.v7 :=
  witness% EdenMoment.prices 4727 Zone590.valid7 Bundle0590.v7
private theorem check4727 : test 4727 Bundle0590.v7 (EdenMoment.prices 4727) pk4727.result = true := by decide +kernel
theorem ok4727 : Done EdenMoment.prices 4727 := ⟨Bundle0590.v7,pk4727,check4727⟩
theorem ready : Complete prices 4724 4728 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4724) (EdenMoment.single ok4725)) (EdenMoment.merge (EdenMoment.single ok4726) (EdenMoment.single ok4727)))
end TiltSeg1181
#print axioms TiltSeg1181.ready
