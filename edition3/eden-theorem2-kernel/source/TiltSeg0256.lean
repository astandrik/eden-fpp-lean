import TiltDB
import TiltImport
import Zone0128
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0256

private noncomputable def pk1024 : Packet EdenMoment.prices 1024 Bundle0128.v0 :=
  witness% EdenMoment.prices 1024 Zone128.valid0 Bundle0128.v0
private theorem check1024 : test 1024 Bundle0128.v0 (EdenMoment.prices 1024) pk1024.result = true := by decide +kernel
theorem ok1024 : Done EdenMoment.prices 1024 := ⟨Bundle0128.v0,pk1024,check1024⟩

private noncomputable def pk1025 : Packet EdenMoment.prices 1025 Bundle0128.v1 :=
  witness% EdenMoment.prices 1025 Zone128.valid1 Bundle0128.v1
private theorem check1025 : test 1025 Bundle0128.v1 (EdenMoment.prices 1025) pk1025.result = true := by decide +kernel
theorem ok1025 : Done EdenMoment.prices 1025 := ⟨Bundle0128.v1,pk1025,check1025⟩

private noncomputable def pk1026 : Packet EdenMoment.prices 1026 Bundle0128.v2 :=
  witness% EdenMoment.prices 1026 Zone128.valid2 Bundle0128.v2
private theorem check1026 : test 1026 Bundle0128.v2 (EdenMoment.prices 1026) pk1026.result = true := by decide +kernel
theorem ok1026 : Done EdenMoment.prices 1026 := ⟨Bundle0128.v2,pk1026,check1026⟩

private noncomputable def pk1027 : Packet EdenMoment.prices 1027 Bundle0128.v3 :=
  witness% EdenMoment.prices 1027 Zone128.valid3 Bundle0128.v3
private theorem check1027 : test 1027 Bundle0128.v3 (EdenMoment.prices 1027) pk1027.result = true := by decide +kernel
theorem ok1027 : Done EdenMoment.prices 1027 := ⟨Bundle0128.v3,pk1027,check1027⟩
theorem ready : Complete prices 1024 1028 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1024) (EdenMoment.single ok1025)) (EdenMoment.merge (EdenMoment.single ok1026) (EdenMoment.single ok1027)))
end TiltSeg0256
#print axioms TiltSeg0256.ready
