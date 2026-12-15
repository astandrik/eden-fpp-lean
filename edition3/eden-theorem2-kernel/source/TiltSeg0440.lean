import TiltDB
import TiltImport
import Zone0220
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0440

private noncomputable def pk1760 : Packet EdenMoment.prices 1760 Bundle0220.v0 :=
  witness% EdenMoment.prices 1760 Zone220.valid0 Bundle0220.v0
private theorem check1760 : test 1760 Bundle0220.v0 (EdenMoment.prices 1760) pk1760.result = true := by decide +kernel
theorem ok1760 : Done EdenMoment.prices 1760 := ⟨Bundle0220.v0,pk1760,check1760⟩

private noncomputable def pk1761 : Packet EdenMoment.prices 1761 Bundle0220.v1 :=
  witness% EdenMoment.prices 1761 Zone220.valid1 Bundle0220.v1
private theorem check1761 : test 1761 Bundle0220.v1 (EdenMoment.prices 1761) pk1761.result = true := by decide +kernel
theorem ok1761 : Done EdenMoment.prices 1761 := ⟨Bundle0220.v1,pk1761,check1761⟩

private noncomputable def pk1762 : Packet EdenMoment.prices 1762 Bundle0220.v2 :=
  witness% EdenMoment.prices 1762 Zone220.valid2 Bundle0220.v2
private theorem check1762 : test 1762 Bundle0220.v2 (EdenMoment.prices 1762) pk1762.result = true := by decide +kernel
theorem ok1762 : Done EdenMoment.prices 1762 := ⟨Bundle0220.v2,pk1762,check1762⟩

private noncomputable def pk1763 : Packet EdenMoment.prices 1763 Bundle0220.v3 :=
  witness% EdenMoment.prices 1763 Zone220.valid3 Bundle0220.v3
private theorem check1763 : test 1763 Bundle0220.v3 (EdenMoment.prices 1763) pk1763.result = true := by decide +kernel
theorem ok1763 : Done EdenMoment.prices 1763 := ⟨Bundle0220.v3,pk1763,check1763⟩
theorem ready : Complete prices 1760 1764 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1760) (EdenMoment.single ok1761)) (EdenMoment.merge (EdenMoment.single ok1762) (EdenMoment.single ok1763)))
end TiltSeg0440
#print axioms TiltSeg0440.ready
