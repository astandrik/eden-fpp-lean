import TiltDB
import TiltImport
import Zone0770
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1540

private noncomputable def pk6160 : Packet EdenMoment.prices 6160 Bundle0770.v0 :=
  witness% EdenMoment.prices 6160 Zone770.valid0 Bundle0770.v0
private theorem check6160 : test 6160 Bundle0770.v0 (EdenMoment.prices 6160) pk6160.result = true := by decide +kernel
theorem ok6160 : Done EdenMoment.prices 6160 := ⟨Bundle0770.v0,pk6160,check6160⟩

private noncomputable def pk6161 : Packet EdenMoment.prices 6161 Bundle0770.v1 :=
  witness% EdenMoment.prices 6161 Zone770.valid1 Bundle0770.v1
private theorem check6161 : test 6161 Bundle0770.v1 (EdenMoment.prices 6161) pk6161.result = true := by decide +kernel
theorem ok6161 : Done EdenMoment.prices 6161 := ⟨Bundle0770.v1,pk6161,check6161⟩

private noncomputable def pk6162 : Packet EdenMoment.prices 6162 Bundle0770.v2 :=
  witness% EdenMoment.prices 6162 Zone770.valid2 Bundle0770.v2
private theorem check6162 : test 6162 Bundle0770.v2 (EdenMoment.prices 6162) pk6162.result = true := by decide +kernel
theorem ok6162 : Done EdenMoment.prices 6162 := ⟨Bundle0770.v2,pk6162,check6162⟩

private noncomputable def pk6163 : Packet EdenMoment.prices 6163 Bundle0770.v3 :=
  witness% EdenMoment.prices 6163 Zone770.valid3 Bundle0770.v3
private theorem check6163 : test 6163 Bundle0770.v3 (EdenMoment.prices 6163) pk6163.result = true := by decide +kernel
theorem ok6163 : Done EdenMoment.prices 6163 := ⟨Bundle0770.v3,pk6163,check6163⟩
theorem ready : Complete prices 6160 6164 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6160) (EdenMoment.single ok6161)) (EdenMoment.merge (EdenMoment.single ok6162) (EdenMoment.single ok6163)))
end TiltSeg1540
#print axioms TiltSeg1540.ready
