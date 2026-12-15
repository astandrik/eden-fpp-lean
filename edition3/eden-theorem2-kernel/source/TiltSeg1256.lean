import TiltDB
import TiltImport
import Zone0628
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1256

private noncomputable def pk5024 : Packet EdenMoment.prices 5024 Bundle0628.v0 :=
  witness% EdenMoment.prices 5024 Zone628.valid0 Bundle0628.v0
private theorem check5024 : test 5024 Bundle0628.v0 (EdenMoment.prices 5024) pk5024.result = true := by decide +kernel
theorem ok5024 : Done EdenMoment.prices 5024 := ⟨Bundle0628.v0,pk5024,check5024⟩

private noncomputable def pk5025 : Packet EdenMoment.prices 5025 Bundle0628.v1 :=
  witness% EdenMoment.prices 5025 Zone628.valid1 Bundle0628.v1
private theorem check5025 : test 5025 Bundle0628.v1 (EdenMoment.prices 5025) pk5025.result = true := by decide +kernel
theorem ok5025 : Done EdenMoment.prices 5025 := ⟨Bundle0628.v1,pk5025,check5025⟩

private noncomputable def pk5026 : Packet EdenMoment.prices 5026 Bundle0628.v2 :=
  witness% EdenMoment.prices 5026 Zone628.valid2 Bundle0628.v2
private theorem check5026 : test 5026 Bundle0628.v2 (EdenMoment.prices 5026) pk5026.result = true := by decide +kernel
theorem ok5026 : Done EdenMoment.prices 5026 := ⟨Bundle0628.v2,pk5026,check5026⟩

private noncomputable def pk5027 : Packet EdenMoment.prices 5027 Bundle0628.v3 :=
  witness% EdenMoment.prices 5027 Zone628.valid3 Bundle0628.v3
private theorem check5027 : test 5027 Bundle0628.v3 (EdenMoment.prices 5027) pk5027.result = true := by decide +kernel
theorem ok5027 : Done EdenMoment.prices 5027 := ⟨Bundle0628.v3,pk5027,check5027⟩
theorem ready : Complete prices 5024 5028 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5024) (EdenMoment.single ok5025)) (EdenMoment.merge (EdenMoment.single ok5026) (EdenMoment.single ok5027)))
end TiltSeg1256
#print axioms TiltSeg1256.ready
