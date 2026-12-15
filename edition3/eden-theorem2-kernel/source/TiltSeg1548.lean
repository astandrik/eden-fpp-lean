import TiltDB
import TiltImport
import Zone0774
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1548

private noncomputable def pk6192 : Packet EdenMoment.prices 6192 Bundle0774.v0 :=
  witness% EdenMoment.prices 6192 Zone774.valid0 Bundle0774.v0
private theorem check6192 : test 6192 Bundle0774.v0 (EdenMoment.prices 6192) pk6192.result = true := by decide +kernel
theorem ok6192 : Done EdenMoment.prices 6192 := ⟨Bundle0774.v0,pk6192,check6192⟩

private noncomputable def pk6193 : Packet EdenMoment.prices 6193 Bundle0774.v1 :=
  witness% EdenMoment.prices 6193 Zone774.valid1 Bundle0774.v1
private theorem check6193 : test 6193 Bundle0774.v1 (EdenMoment.prices 6193) pk6193.result = true := by decide +kernel
theorem ok6193 : Done EdenMoment.prices 6193 := ⟨Bundle0774.v1,pk6193,check6193⟩

private noncomputable def pk6194 : Packet EdenMoment.prices 6194 Bundle0774.v2 :=
  witness% EdenMoment.prices 6194 Zone774.valid2 Bundle0774.v2
private theorem check6194 : test 6194 Bundle0774.v2 (EdenMoment.prices 6194) pk6194.result = true := by decide +kernel
theorem ok6194 : Done EdenMoment.prices 6194 := ⟨Bundle0774.v2,pk6194,check6194⟩

private noncomputable def pk6195 : Packet EdenMoment.prices 6195 Bundle0774.v3 :=
  witness% EdenMoment.prices 6195 Zone774.valid3 Bundle0774.v3
private theorem check6195 : test 6195 Bundle0774.v3 (EdenMoment.prices 6195) pk6195.result = true := by decide +kernel
theorem ok6195 : Done EdenMoment.prices 6195 := ⟨Bundle0774.v3,pk6195,check6195⟩
theorem ready : Complete prices 6192 6196 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6192) (EdenMoment.single ok6193)) (EdenMoment.merge (EdenMoment.single ok6194) (EdenMoment.single ok6195)))
end TiltSeg1548
#print axioms TiltSeg1548.ready
