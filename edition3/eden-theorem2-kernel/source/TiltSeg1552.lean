import TiltDB
import TiltImport
import Zone0776
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1552

private noncomputable def pk6208 : Packet EdenMoment.prices 6208 Bundle0776.v0 :=
  witness% EdenMoment.prices 6208 Zone776.valid0 Bundle0776.v0
private theorem check6208 : test 6208 Bundle0776.v0 (EdenMoment.prices 6208) pk6208.result = true := by decide +kernel
theorem ok6208 : Done EdenMoment.prices 6208 := ⟨Bundle0776.v0,pk6208,check6208⟩

private noncomputable def pk6209 : Packet EdenMoment.prices 6209 Bundle0776.v1 :=
  witness% EdenMoment.prices 6209 Zone776.valid1 Bundle0776.v1
private theorem check6209 : test 6209 Bundle0776.v1 (EdenMoment.prices 6209) pk6209.result = true := by decide +kernel
theorem ok6209 : Done EdenMoment.prices 6209 := ⟨Bundle0776.v1,pk6209,check6209⟩

private noncomputable def pk6210 : Packet EdenMoment.prices 6210 Bundle0776.v2 :=
  witness% EdenMoment.prices 6210 Zone776.valid2 Bundle0776.v2
private theorem check6210 : test 6210 Bundle0776.v2 (EdenMoment.prices 6210) pk6210.result = true := by decide +kernel
theorem ok6210 : Done EdenMoment.prices 6210 := ⟨Bundle0776.v2,pk6210,check6210⟩

private noncomputable def pk6211 : Packet EdenMoment.prices 6211 Bundle0776.v3 :=
  witness% EdenMoment.prices 6211 Zone776.valid3 Bundle0776.v3
private theorem check6211 : test 6211 Bundle0776.v3 (EdenMoment.prices 6211) pk6211.result = true := by decide +kernel
theorem ok6211 : Done EdenMoment.prices 6211 := ⟨Bundle0776.v3,pk6211,check6211⟩
theorem ready : Complete prices 6208 6212 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6208) (EdenMoment.single ok6209)) (EdenMoment.merge (EdenMoment.single ok6210) (EdenMoment.single ok6211)))
end TiltSeg1552
#print axioms TiltSeg1552.ready
