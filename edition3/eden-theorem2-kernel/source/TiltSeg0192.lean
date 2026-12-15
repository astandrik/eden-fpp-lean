import TiltDB
import TiltImport
import Zone0096
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0192

private noncomputable def pk768 : Packet EdenMoment.prices 768 Bundle0096.v0 :=
  witness% EdenMoment.prices 768 Zone96.valid0 Bundle0096.v0
private theorem check768 : test 768 Bundle0096.v0 (EdenMoment.prices 768) pk768.result = true := by decide +kernel
theorem ok768 : Done EdenMoment.prices 768 := ⟨Bundle0096.v0,pk768,check768⟩

private noncomputable def pk769 : Packet EdenMoment.prices 769 Bundle0096.v1 :=
  witness% EdenMoment.prices 769 Zone96.valid1 Bundle0096.v1
private theorem check769 : test 769 Bundle0096.v1 (EdenMoment.prices 769) pk769.result = true := by decide +kernel
theorem ok769 : Done EdenMoment.prices 769 := ⟨Bundle0096.v1,pk769,check769⟩

private noncomputable def pk770 : Packet EdenMoment.prices 770 Bundle0096.v2 :=
  witness% EdenMoment.prices 770 Zone96.valid2 Bundle0096.v2
private theorem check770 : test 770 Bundle0096.v2 (EdenMoment.prices 770) pk770.result = true := by decide +kernel
theorem ok770 : Done EdenMoment.prices 770 := ⟨Bundle0096.v2,pk770,check770⟩

private noncomputable def pk771 : Packet EdenMoment.prices 771 Bundle0096.v3 :=
  witness% EdenMoment.prices 771 Zone96.valid3 Bundle0096.v3
private theorem check771 : test 771 Bundle0096.v3 (EdenMoment.prices 771) pk771.result = true := by decide +kernel
theorem ok771 : Done EdenMoment.prices 771 := ⟨Bundle0096.v3,pk771,check771⟩
theorem ready : Complete prices 768 772 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok768) (EdenMoment.single ok769)) (EdenMoment.merge (EdenMoment.single ok770) (EdenMoment.single ok771)))
end TiltSeg0192
#print axioms TiltSeg0192.ready
