import TiltDB
import TiltImport
import Zone0716
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1433

private noncomputable def pk5732 : Packet EdenMoment.prices 5732 Bundle0716.v4 :=
  witness% EdenMoment.prices 5732 Zone716.valid4 Bundle0716.v4
private theorem check5732 : test 5732 Bundle0716.v4 (EdenMoment.prices 5732) pk5732.result = true := by decide +kernel
theorem ok5732 : Done EdenMoment.prices 5732 := ⟨Bundle0716.v4,pk5732,check5732⟩

private noncomputable def pk5733 : Packet EdenMoment.prices 5733 Bundle0716.v5 :=
  witness% EdenMoment.prices 5733 Zone716.valid5 Bundle0716.v5
private theorem check5733 : test 5733 Bundle0716.v5 (EdenMoment.prices 5733) pk5733.result = true := by decide +kernel
theorem ok5733 : Done EdenMoment.prices 5733 := ⟨Bundle0716.v5,pk5733,check5733⟩

private noncomputable def pk5734 : Packet EdenMoment.prices 5734 Bundle0716.v6 :=
  witness% EdenMoment.prices 5734 Zone716.valid6 Bundle0716.v6
private theorem check5734 : test 5734 Bundle0716.v6 (EdenMoment.prices 5734) pk5734.result = true := by decide +kernel
theorem ok5734 : Done EdenMoment.prices 5734 := ⟨Bundle0716.v6,pk5734,check5734⟩

private noncomputable def pk5735 : Packet EdenMoment.prices 5735 Bundle0716.v7 :=
  witness% EdenMoment.prices 5735 Zone716.valid7 Bundle0716.v7
private theorem check5735 : test 5735 Bundle0716.v7 (EdenMoment.prices 5735) pk5735.result = true := by decide +kernel
theorem ok5735 : Done EdenMoment.prices 5735 := ⟨Bundle0716.v7,pk5735,check5735⟩
theorem ready : Complete prices 5732 5736 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5732) (EdenMoment.single ok5733)) (EdenMoment.merge (EdenMoment.single ok5734) (EdenMoment.single ok5735)))
end TiltSeg1433
#print axioms TiltSeg1433.ready
