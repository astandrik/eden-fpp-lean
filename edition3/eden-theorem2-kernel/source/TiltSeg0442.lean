import TiltDB
import TiltImport
import Zone0221
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0442

private noncomputable def pk1768 : Packet EdenMoment.prices 1768 Bundle0221.v0 :=
  witness% EdenMoment.prices 1768 Zone221.valid0 Bundle0221.v0
private theorem check1768 : test 1768 Bundle0221.v0 (EdenMoment.prices 1768) pk1768.result = true := by decide +kernel
theorem ok1768 : Done EdenMoment.prices 1768 := ⟨Bundle0221.v0,pk1768,check1768⟩

private noncomputable def pk1769 : Packet EdenMoment.prices 1769 Bundle0221.v1 :=
  witness% EdenMoment.prices 1769 Zone221.valid1 Bundle0221.v1
private theorem check1769 : test 1769 Bundle0221.v1 (EdenMoment.prices 1769) pk1769.result = true := by decide +kernel
theorem ok1769 : Done EdenMoment.prices 1769 := ⟨Bundle0221.v1,pk1769,check1769⟩

private noncomputable def pk1770 : Packet EdenMoment.prices 1770 Bundle0221.v2 :=
  witness% EdenMoment.prices 1770 Zone221.valid2 Bundle0221.v2
private theorem check1770 : test 1770 Bundle0221.v2 (EdenMoment.prices 1770) pk1770.result = true := by decide +kernel
theorem ok1770 : Done EdenMoment.prices 1770 := ⟨Bundle0221.v2,pk1770,check1770⟩

private noncomputable def pk1771 : Packet EdenMoment.prices 1771 Bundle0221.v3 :=
  witness% EdenMoment.prices 1771 Zone221.valid3 Bundle0221.v3
private theorem check1771 : test 1771 Bundle0221.v3 (EdenMoment.prices 1771) pk1771.result = true := by decide +kernel
theorem ok1771 : Done EdenMoment.prices 1771 := ⟨Bundle0221.v3,pk1771,check1771⟩
theorem ready : Complete prices 1768 1772 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1768) (EdenMoment.single ok1769)) (EdenMoment.merge (EdenMoment.single ok1770) (EdenMoment.single ok1771)))
end TiltSeg0442
#print axioms TiltSeg0442.ready
