import TiltDB
import TiltImport
import Zone0769
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1538

private noncomputable def pk6152 : Packet EdenMoment.prices 6152 Bundle0769.v0 :=
  witness% EdenMoment.prices 6152 Zone769.valid0 Bundle0769.v0
private theorem check6152 : test 6152 Bundle0769.v0 (EdenMoment.prices 6152) pk6152.result = true := by decide +kernel
theorem ok6152 : Done EdenMoment.prices 6152 := ⟨Bundle0769.v0,pk6152,check6152⟩

private noncomputable def pk6153 : Packet EdenMoment.prices 6153 Bundle0769.v1 :=
  witness% EdenMoment.prices 6153 Zone769.valid1 Bundle0769.v1
private theorem check6153 : test 6153 Bundle0769.v1 (EdenMoment.prices 6153) pk6153.result = true := by decide +kernel
theorem ok6153 : Done EdenMoment.prices 6153 := ⟨Bundle0769.v1,pk6153,check6153⟩

private noncomputable def pk6154 : Packet EdenMoment.prices 6154 Bundle0769.v2 :=
  witness% EdenMoment.prices 6154 Zone769.valid2 Bundle0769.v2
private theorem check6154 : test 6154 Bundle0769.v2 (EdenMoment.prices 6154) pk6154.result = true := by decide +kernel
theorem ok6154 : Done EdenMoment.prices 6154 := ⟨Bundle0769.v2,pk6154,check6154⟩

private noncomputable def pk6155 : Packet EdenMoment.prices 6155 Bundle0769.v3 :=
  witness% EdenMoment.prices 6155 Zone769.valid3 Bundle0769.v3
private theorem check6155 : test 6155 Bundle0769.v3 (EdenMoment.prices 6155) pk6155.result = true := by decide +kernel
theorem ok6155 : Done EdenMoment.prices 6155 := ⟨Bundle0769.v3,pk6155,check6155⟩
theorem ready : Complete prices 6152 6156 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6152) (EdenMoment.single ok6153)) (EdenMoment.merge (EdenMoment.single ok6154) (EdenMoment.single ok6155)))
end TiltSeg1538
#print axioms TiltSeg1538.ready
