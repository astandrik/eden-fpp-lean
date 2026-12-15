import TiltDB
import TiltImport
import Zone0048
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0096

private noncomputable def pk384 : Packet EdenMoment.prices 384 Bundle0048.v0 :=
  witness% EdenMoment.prices 384 Zone48.valid0 Bundle0048.v0
private theorem check384 : test 384 Bundle0048.v0 (EdenMoment.prices 384) pk384.result = true := by decide +kernel
theorem ok384 : Done EdenMoment.prices 384 := ⟨Bundle0048.v0,pk384,check384⟩

private noncomputable def pk385 : Packet EdenMoment.prices 385 Bundle0048.v1 :=
  witness% EdenMoment.prices 385 Zone48.valid1 Bundle0048.v1
private theorem check385 : test 385 Bundle0048.v1 (EdenMoment.prices 385) pk385.result = true := by decide +kernel
theorem ok385 : Done EdenMoment.prices 385 := ⟨Bundle0048.v1,pk385,check385⟩

private noncomputable def pk386 : Packet EdenMoment.prices 386 Bundle0048.v2 :=
  witness% EdenMoment.prices 386 Zone48.valid2 Bundle0048.v2
private theorem check386 : test 386 Bundle0048.v2 (EdenMoment.prices 386) pk386.result = true := by decide +kernel
theorem ok386 : Done EdenMoment.prices 386 := ⟨Bundle0048.v2,pk386,check386⟩

private noncomputable def pk387 : Packet EdenMoment.prices 387 Bundle0048.v3 :=
  witness% EdenMoment.prices 387 Zone48.valid3 Bundle0048.v3
private theorem check387 : test 387 Bundle0048.v3 (EdenMoment.prices 387) pk387.result = true := by decide +kernel
theorem ok387 : Done EdenMoment.prices 387 := ⟨Bundle0048.v3,pk387,check387⟩
theorem ready : Complete prices 384 388 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok384) (EdenMoment.single ok385)) (EdenMoment.merge (EdenMoment.single ok386) (EdenMoment.single ok387)))
end TiltSeg0096
#print axioms TiltSeg0096.ready
