import TiltDB
import TiltImport
import Zone0032
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0064

private noncomputable def pk256 : Packet EdenMoment.prices 256 Bundle0032.v0 :=
  witness% EdenMoment.prices 256 Zone32.valid0 Bundle0032.v0
private theorem check256 : test 256 Bundle0032.v0 (EdenMoment.prices 256) pk256.result = true := by decide +kernel
theorem ok256 : Done EdenMoment.prices 256 := ⟨Bundle0032.v0,pk256,check256⟩

private noncomputable def pk257 : Packet EdenMoment.prices 257 Bundle0032.v1 :=
  witness% EdenMoment.prices 257 Zone32.valid1 Bundle0032.v1
private theorem check257 : test 257 Bundle0032.v1 (EdenMoment.prices 257) pk257.result = true := by decide +kernel
theorem ok257 : Done EdenMoment.prices 257 := ⟨Bundle0032.v1,pk257,check257⟩

private noncomputable def pk258 : Packet EdenMoment.prices 258 Bundle0032.v2 :=
  witness% EdenMoment.prices 258 Zone32.valid2 Bundle0032.v2
private theorem check258 : test 258 Bundle0032.v2 (EdenMoment.prices 258) pk258.result = true := by decide +kernel
theorem ok258 : Done EdenMoment.prices 258 := ⟨Bundle0032.v2,pk258,check258⟩

private noncomputable def pk259 : Packet EdenMoment.prices 259 Bundle0032.v3 :=
  witness% EdenMoment.prices 259 Zone32.valid3 Bundle0032.v3
private theorem check259 : test 259 Bundle0032.v3 (EdenMoment.prices 259) pk259.result = true := by decide +kernel
theorem ok259 : Done EdenMoment.prices 259 := ⟨Bundle0032.v3,pk259,check259⟩
theorem ready : Complete prices 256 260 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok256) (EdenMoment.single ok257)) (EdenMoment.merge (EdenMoment.single ok258) (EdenMoment.single ok259)))
end TiltSeg0064
#print axioms TiltSeg0064.ready
