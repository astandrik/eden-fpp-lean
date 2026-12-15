import TiltDB
import TiltImport
import Zone0050
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0100

private noncomputable def pk400 : Packet EdenMoment.prices 400 Bundle0050.v0 :=
  witness% EdenMoment.prices 400 Zone50.valid0 Bundle0050.v0
private theorem check400 : test 400 Bundle0050.v0 (EdenMoment.prices 400) pk400.result = true := by decide +kernel
theorem ok400 : Done EdenMoment.prices 400 := ⟨Bundle0050.v0,pk400,check400⟩

private noncomputable def pk401 : Packet EdenMoment.prices 401 Bundle0050.v1 :=
  witness% EdenMoment.prices 401 Zone50.valid1 Bundle0050.v1
private theorem check401 : test 401 Bundle0050.v1 (EdenMoment.prices 401) pk401.result = true := by decide +kernel
theorem ok401 : Done EdenMoment.prices 401 := ⟨Bundle0050.v1,pk401,check401⟩

private noncomputable def pk402 : Packet EdenMoment.prices 402 Bundle0050.v2 :=
  witness% EdenMoment.prices 402 Zone50.valid2 Bundle0050.v2
private theorem check402 : test 402 Bundle0050.v2 (EdenMoment.prices 402) pk402.result = true := by decide +kernel
theorem ok402 : Done EdenMoment.prices 402 := ⟨Bundle0050.v2,pk402,check402⟩

private noncomputable def pk403 : Packet EdenMoment.prices 403 Bundle0050.v3 :=
  witness% EdenMoment.prices 403 Zone50.valid3 Bundle0050.v3
private theorem check403 : test 403 Bundle0050.v3 (EdenMoment.prices 403) pk403.result = true := by decide +kernel
theorem ok403 : Done EdenMoment.prices 403 := ⟨Bundle0050.v3,pk403,check403⟩
theorem ready : Complete prices 400 404 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok400) (EdenMoment.single ok401)) (EdenMoment.merge (EdenMoment.single ok402) (EdenMoment.single ok403)))
end TiltSeg0100
#print axioms TiltSeg0100.ready
