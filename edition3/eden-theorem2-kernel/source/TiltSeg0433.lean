import TiltDB
import TiltImport
import Zone0216
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0433

private noncomputable def pk1732 : Packet EdenMoment.prices 1732 Bundle0216.v4 :=
  witness% EdenMoment.prices 1732 Zone216.valid4 Bundle0216.v4
private theorem check1732 : test 1732 Bundle0216.v4 (EdenMoment.prices 1732) pk1732.result = true := by decide +kernel
theorem ok1732 : Done EdenMoment.prices 1732 := ⟨Bundle0216.v4,pk1732,check1732⟩

private noncomputable def pk1733 : Packet EdenMoment.prices 1733 Bundle0216.v5 :=
  witness% EdenMoment.prices 1733 Zone216.valid5 Bundle0216.v5
private theorem check1733 : test 1733 Bundle0216.v5 (EdenMoment.prices 1733) pk1733.result = true := by decide +kernel
theorem ok1733 : Done EdenMoment.prices 1733 := ⟨Bundle0216.v5,pk1733,check1733⟩

private noncomputable def pk1734 : Packet EdenMoment.prices 1734 Bundle0216.v6 :=
  witness% EdenMoment.prices 1734 Zone216.valid6 Bundle0216.v6
private theorem check1734 : test 1734 Bundle0216.v6 (EdenMoment.prices 1734) pk1734.result = true := by decide +kernel
theorem ok1734 : Done EdenMoment.prices 1734 := ⟨Bundle0216.v6,pk1734,check1734⟩

private noncomputable def pk1735 : Packet EdenMoment.prices 1735 Bundle0216.v7 :=
  witness% EdenMoment.prices 1735 Zone216.valid7 Bundle0216.v7
private theorem check1735 : test 1735 Bundle0216.v7 (EdenMoment.prices 1735) pk1735.result = true := by decide +kernel
theorem ok1735 : Done EdenMoment.prices 1735 := ⟨Bundle0216.v7,pk1735,check1735⟩
theorem ready : Complete prices 1732 1736 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1732) (EdenMoment.single ok1733)) (EdenMoment.merge (EdenMoment.single ok1734) (EdenMoment.single ok1735)))
end TiltSeg0433
#print axioms TiltSeg0433.ready
