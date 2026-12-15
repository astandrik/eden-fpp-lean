import TiltDB
import TiltImport
import Zone0340
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0681

private noncomputable def pk2724 : Packet EdenMoment.prices 2724 Bundle0340.v4 :=
  witness% EdenMoment.prices 2724 Zone340.valid4 Bundle0340.v4
private theorem check2724 : test 2724 Bundle0340.v4 (EdenMoment.prices 2724) pk2724.result = true := by decide +kernel
theorem ok2724 : Done EdenMoment.prices 2724 := ⟨Bundle0340.v4,pk2724,check2724⟩

private noncomputable def pk2725 : Packet EdenMoment.prices 2725 Bundle0340.v5 :=
  witness% EdenMoment.prices 2725 Zone340.valid5 Bundle0340.v5
private theorem check2725 : test 2725 Bundle0340.v5 (EdenMoment.prices 2725) pk2725.result = true := by decide +kernel
theorem ok2725 : Done EdenMoment.prices 2725 := ⟨Bundle0340.v5,pk2725,check2725⟩

private noncomputable def pk2726 : Packet EdenMoment.prices 2726 Bundle0340.v6 :=
  witness% EdenMoment.prices 2726 Zone340.valid6 Bundle0340.v6
private theorem check2726 : test 2726 Bundle0340.v6 (EdenMoment.prices 2726) pk2726.result = true := by decide +kernel
theorem ok2726 : Done EdenMoment.prices 2726 := ⟨Bundle0340.v6,pk2726,check2726⟩

private noncomputable def pk2727 : Packet EdenMoment.prices 2727 Bundle0340.v7 :=
  witness% EdenMoment.prices 2727 Zone340.valid7 Bundle0340.v7
private theorem check2727 : test 2727 Bundle0340.v7 (EdenMoment.prices 2727) pk2727.result = true := by decide +kernel
theorem ok2727 : Done EdenMoment.prices 2727 := ⟨Bundle0340.v7,pk2727,check2727⟩
theorem ready : Complete prices 2724 2728 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2724) (EdenMoment.single ok2725)) (EdenMoment.merge (EdenMoment.single ok2726) (EdenMoment.single ok2727)))
end TiltSeg0681
#print axioms TiltSeg0681.ready
