import TiltDB
import TiltImport
import Zone0341
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0683

private noncomputable def pk2732 : Packet EdenMoment.prices 2732 Bundle0341.v4 :=
  witness% EdenMoment.prices 2732 Zone341.valid4 Bundle0341.v4
private theorem check2732 : test 2732 Bundle0341.v4 (EdenMoment.prices 2732) pk2732.result = true := by decide +kernel
theorem ok2732 : Done EdenMoment.prices 2732 := ⟨Bundle0341.v4,pk2732,check2732⟩

private noncomputable def pk2733 : Packet EdenMoment.prices 2733 Bundle0341.v5 :=
  witness% EdenMoment.prices 2733 Zone341.valid5 Bundle0341.v5
private theorem check2733 : test 2733 Bundle0341.v5 (EdenMoment.prices 2733) pk2733.result = true := by decide +kernel
theorem ok2733 : Done EdenMoment.prices 2733 := ⟨Bundle0341.v5,pk2733,check2733⟩

private noncomputable def pk2734 : Packet EdenMoment.prices 2734 Bundle0341.v6 :=
  witness% EdenMoment.prices 2734 Zone341.valid6 Bundle0341.v6
private theorem check2734 : test 2734 Bundle0341.v6 (EdenMoment.prices 2734) pk2734.result = true := by decide +kernel
theorem ok2734 : Done EdenMoment.prices 2734 := ⟨Bundle0341.v6,pk2734,check2734⟩

private noncomputable def pk2735 : Packet EdenMoment.prices 2735 Bundle0341.v7 :=
  witness% EdenMoment.prices 2735 Zone341.valid7 Bundle0341.v7
private theorem check2735 : test 2735 Bundle0341.v7 (EdenMoment.prices 2735) pk2735.result = true := by decide +kernel
theorem ok2735 : Done EdenMoment.prices 2735 := ⟨Bundle0341.v7,pk2735,check2735⟩
theorem ready : Complete prices 2732 2736 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2732) (EdenMoment.single ok2733)) (EdenMoment.merge (EdenMoment.single ok2734) (EdenMoment.single ok2735)))
end TiltSeg0683
#print axioms TiltSeg0683.ready
