import TiltDB
import TiltImport
import Zone0721
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1442

private noncomputable def pk5768 : Packet EdenMoment.prices 5768 Bundle0721.v0 :=
  witness% EdenMoment.prices 5768 Zone721.valid0 Bundle0721.v0
private theorem check5768 : test 5768 Bundle0721.v0 (EdenMoment.prices 5768) pk5768.result = true := by decide +kernel
theorem ok5768 : Done EdenMoment.prices 5768 := ⟨Bundle0721.v0,pk5768,check5768⟩

private noncomputable def pk5769 : Packet EdenMoment.prices 5769 Bundle0721.v1 :=
  witness% EdenMoment.prices 5769 Zone721.valid1 Bundle0721.v1
private theorem check5769 : test 5769 Bundle0721.v1 (EdenMoment.prices 5769) pk5769.result = true := by decide +kernel
theorem ok5769 : Done EdenMoment.prices 5769 := ⟨Bundle0721.v1,pk5769,check5769⟩

private noncomputable def pk5770 : Packet EdenMoment.prices 5770 Bundle0721.v2 :=
  witness% EdenMoment.prices 5770 Zone721.valid2 Bundle0721.v2
private theorem check5770 : test 5770 Bundle0721.v2 (EdenMoment.prices 5770) pk5770.result = true := by decide +kernel
theorem ok5770 : Done EdenMoment.prices 5770 := ⟨Bundle0721.v2,pk5770,check5770⟩

private noncomputable def pk5771 : Packet EdenMoment.prices 5771 Bundle0721.v3 :=
  witness% EdenMoment.prices 5771 Zone721.valid3 Bundle0721.v3
private theorem check5771 : test 5771 Bundle0721.v3 (EdenMoment.prices 5771) pk5771.result = true := by decide +kernel
theorem ok5771 : Done EdenMoment.prices 5771 := ⟨Bundle0721.v3,pk5771,check5771⟩
theorem ready : Complete prices 5768 5772 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5768) (EdenMoment.single ok5769)) (EdenMoment.merge (EdenMoment.single ok5770) (EdenMoment.single ok5771)))
end TiltSeg1442
#print axioms TiltSeg1442.ready
