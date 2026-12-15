import TiltDB
import TiltImport
import Zone0548
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1096

private noncomputable def pk4384 : Packet EdenMoment.prices 4384 Bundle0548.v0 :=
  witness% EdenMoment.prices 4384 Zone548.valid0 Bundle0548.v0
private theorem check4384 : test 4384 Bundle0548.v0 (EdenMoment.prices 4384) pk4384.result = true := by decide +kernel
theorem ok4384 : Done EdenMoment.prices 4384 := ⟨Bundle0548.v0,pk4384,check4384⟩

private noncomputable def pk4385 : Packet EdenMoment.prices 4385 Bundle0548.v1 :=
  witness% EdenMoment.prices 4385 Zone548.valid1 Bundle0548.v1
private theorem check4385 : test 4385 Bundle0548.v1 (EdenMoment.prices 4385) pk4385.result = true := by decide +kernel
theorem ok4385 : Done EdenMoment.prices 4385 := ⟨Bundle0548.v1,pk4385,check4385⟩

private noncomputable def pk4386 : Packet EdenMoment.prices 4386 Bundle0548.v2 :=
  witness% EdenMoment.prices 4386 Zone548.valid2 Bundle0548.v2
private theorem check4386 : test 4386 Bundle0548.v2 (EdenMoment.prices 4386) pk4386.result = true := by decide +kernel
theorem ok4386 : Done EdenMoment.prices 4386 := ⟨Bundle0548.v2,pk4386,check4386⟩

private noncomputable def pk4387 : Packet EdenMoment.prices 4387 Bundle0548.v3 :=
  witness% EdenMoment.prices 4387 Zone548.valid3 Bundle0548.v3
private theorem check4387 : test 4387 Bundle0548.v3 (EdenMoment.prices 4387) pk4387.result = true := by decide +kernel
theorem ok4387 : Done EdenMoment.prices 4387 := ⟨Bundle0548.v3,pk4387,check4387⟩
theorem ready : Complete prices 4384 4388 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4384) (EdenMoment.single ok4385)) (EdenMoment.merge (EdenMoment.single ok4386) (EdenMoment.single ok4387)))
end TiltSeg1096
#print axioms TiltSeg1096.ready
