import TiltDB
import TiltImport
import Zone0768
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1536

private noncomputable def pk6144 : Packet EdenMoment.prices 6144 Bundle0768.v0 :=
  witness% EdenMoment.prices 6144 Zone768.valid0 Bundle0768.v0
private theorem check6144 : test 6144 Bundle0768.v0 (EdenMoment.prices 6144) pk6144.result = true := by decide +kernel
theorem ok6144 : Done EdenMoment.prices 6144 := ⟨Bundle0768.v0,pk6144,check6144⟩

private noncomputable def pk6145 : Packet EdenMoment.prices 6145 Bundle0768.v1 :=
  witness% EdenMoment.prices 6145 Zone768.valid1 Bundle0768.v1
private theorem check6145 : test 6145 Bundle0768.v1 (EdenMoment.prices 6145) pk6145.result = true := by decide +kernel
theorem ok6145 : Done EdenMoment.prices 6145 := ⟨Bundle0768.v1,pk6145,check6145⟩

private noncomputable def pk6146 : Packet EdenMoment.prices 6146 Bundle0768.v2 :=
  witness% EdenMoment.prices 6146 Zone768.valid2 Bundle0768.v2
private theorem check6146 : test 6146 Bundle0768.v2 (EdenMoment.prices 6146) pk6146.result = true := by decide +kernel
theorem ok6146 : Done EdenMoment.prices 6146 := ⟨Bundle0768.v2,pk6146,check6146⟩

private noncomputable def pk6147 : Packet EdenMoment.prices 6147 Bundle0768.v3 :=
  witness% EdenMoment.prices 6147 Zone768.valid3 Bundle0768.v3
private theorem check6147 : test 6147 Bundle0768.v3 (EdenMoment.prices 6147) pk6147.result = true := by decide +kernel
theorem ok6147 : Done EdenMoment.prices 6147 := ⟨Bundle0768.v3,pk6147,check6147⟩
theorem ready : Complete prices 6144 6148 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6144) (EdenMoment.single ok6145)) (EdenMoment.merge (EdenMoment.single ok6146) (EdenMoment.single ok6147)))
end TiltSeg1536
#print axioms TiltSeg1536.ready
