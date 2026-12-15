import TiltDB
import TiltImport
import Zone0215
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0431

private noncomputable def pk1724 : Packet EdenMoment.prices 1724 Bundle0215.v4 :=
  witness% EdenMoment.prices 1724 Zone215.valid4 Bundle0215.v4
private theorem check1724 : test 1724 Bundle0215.v4 (EdenMoment.prices 1724) pk1724.result = true := by decide +kernel
theorem ok1724 : Done EdenMoment.prices 1724 := ⟨Bundle0215.v4,pk1724,check1724⟩

private noncomputable def pk1725 : Packet EdenMoment.prices 1725 Bundle0215.v5 :=
  witness% EdenMoment.prices 1725 Zone215.valid5 Bundle0215.v5
private theorem check1725 : test 1725 Bundle0215.v5 (EdenMoment.prices 1725) pk1725.result = true := by decide +kernel
theorem ok1725 : Done EdenMoment.prices 1725 := ⟨Bundle0215.v5,pk1725,check1725⟩

private noncomputable def pk1726 : Packet EdenMoment.prices 1726 Bundle0215.v6 :=
  witness% EdenMoment.prices 1726 Zone215.valid6 Bundle0215.v6
private theorem check1726 : test 1726 Bundle0215.v6 (EdenMoment.prices 1726) pk1726.result = true := by decide +kernel
theorem ok1726 : Done EdenMoment.prices 1726 := ⟨Bundle0215.v6,pk1726,check1726⟩

private noncomputable def pk1727 : Packet EdenMoment.prices 1727 Bundle0215.v7 :=
  witness% EdenMoment.prices 1727 Zone215.valid7 Bundle0215.v7
private theorem check1727 : test 1727 Bundle0215.v7 (EdenMoment.prices 1727) pk1727.result = true := by decide +kernel
theorem ok1727 : Done EdenMoment.prices 1727 := ⟨Bundle0215.v7,pk1727,check1727⟩
theorem ready : Complete prices 1724 1728 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1724) (EdenMoment.single ok1725)) (EdenMoment.merge (EdenMoment.single ok1726) (EdenMoment.single ok1727)))
end TiltSeg0431
#print axioms TiltSeg0431.ready
