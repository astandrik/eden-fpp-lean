import TiltDB
import TiltImport
import Zone0002
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0004

private noncomputable def pk16 : Packet EdenMoment.prices 16 Bundle0002.v0 :=
  witness% EdenMoment.prices 16 Zone2.valid0 Bundle0002.v0
private theorem check16 : test 16 Bundle0002.v0 (EdenMoment.prices 16) pk16.result = true := by decide +kernel
theorem ok16 : Done EdenMoment.prices 16 := ⟨Bundle0002.v0,pk16,check16⟩

private noncomputable def pk17 : Packet EdenMoment.prices 17 Bundle0002.v1 :=
  witness% EdenMoment.prices 17 Zone2.valid1 Bundle0002.v1
private theorem check17 : test 17 Bundle0002.v1 (EdenMoment.prices 17) pk17.result = true := by decide +kernel
theorem ok17 : Done EdenMoment.prices 17 := ⟨Bundle0002.v1,pk17,check17⟩

private noncomputable def pk18 : Packet EdenMoment.prices 18 Bundle0002.v2 :=
  witness% EdenMoment.prices 18 Zone2.valid2 Bundle0002.v2
private theorem check18 : test 18 Bundle0002.v2 (EdenMoment.prices 18) pk18.result = true := by decide +kernel
theorem ok18 : Done EdenMoment.prices 18 := ⟨Bundle0002.v2,pk18,check18⟩

private noncomputable def pk19 : Packet EdenMoment.prices 19 Bundle0002.v3 :=
  witness% EdenMoment.prices 19 Zone2.valid3 Bundle0002.v3
private theorem check19 : test 19 Bundle0002.v3 (EdenMoment.prices 19) pk19.result = true := by decide +kernel
theorem ok19 : Done EdenMoment.prices 19 := ⟨Bundle0002.v3,pk19,check19⟩
theorem ready : Complete prices 16 20 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok16) (EdenMoment.single ok17)) (EdenMoment.merge (EdenMoment.single ok18) (EdenMoment.single ok19)))
end TiltSeg0004
#print axioms TiltSeg0004.ready
