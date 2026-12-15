import TiltDB
import TiltImport
import Zone0269
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0538

private noncomputable def pk2152 : Packet EdenMoment.prices 2152 Bundle0269.v0 :=
  witness% EdenMoment.prices 2152 Zone269.valid0 Bundle0269.v0
private theorem check2152 : test 2152 Bundle0269.v0 (EdenMoment.prices 2152) pk2152.result = true := by decide +kernel
theorem ok2152 : Done EdenMoment.prices 2152 := ⟨Bundle0269.v0,pk2152,check2152⟩

private noncomputable def pk2153 : Packet EdenMoment.prices 2153 Bundle0269.v1 :=
  witness% EdenMoment.prices 2153 Zone269.valid1 Bundle0269.v1
private theorem check2153 : test 2153 Bundle0269.v1 (EdenMoment.prices 2153) pk2153.result = true := by decide +kernel
theorem ok2153 : Done EdenMoment.prices 2153 := ⟨Bundle0269.v1,pk2153,check2153⟩

private noncomputable def pk2154 : Packet EdenMoment.prices 2154 Bundle0269.v2 :=
  witness% EdenMoment.prices 2154 Zone269.valid2 Bundle0269.v2
private theorem check2154 : test 2154 Bundle0269.v2 (EdenMoment.prices 2154) pk2154.result = true := by decide +kernel
theorem ok2154 : Done EdenMoment.prices 2154 := ⟨Bundle0269.v2,pk2154,check2154⟩

private noncomputable def pk2155 : Packet EdenMoment.prices 2155 Bundle0269.v3 :=
  witness% EdenMoment.prices 2155 Zone269.valid3 Bundle0269.v3
private theorem check2155 : test 2155 Bundle0269.v3 (EdenMoment.prices 2155) pk2155.result = true := by decide +kernel
theorem ok2155 : Done EdenMoment.prices 2155 := ⟨Bundle0269.v3,pk2155,check2155⟩
theorem ready : Complete prices 2152 2156 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2152) (EdenMoment.single ok2153)) (EdenMoment.merge (EdenMoment.single ok2154) (EdenMoment.single ok2155)))
end TiltSeg0538
#print axioms TiltSeg0538.ready
