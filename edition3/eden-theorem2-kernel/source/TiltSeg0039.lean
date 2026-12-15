import TiltDB
import TiltImport
import Zone0019
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0039

private noncomputable def pk156 : Packet EdenMoment.prices 156 Bundle0019.v4 :=
  witness% EdenMoment.prices 156 Zone19.valid4 Bundle0019.v4
private theorem check156 : test 156 Bundle0019.v4 (EdenMoment.prices 156) pk156.result = true := by decide +kernel
theorem ok156 : Done EdenMoment.prices 156 := ⟨Bundle0019.v4,pk156,check156⟩

private noncomputable def pk157 : Packet EdenMoment.prices 157 Bundle0019.v5 :=
  witness% EdenMoment.prices 157 Zone19.valid5 Bundle0019.v5
private theorem check157 : test 157 Bundle0019.v5 (EdenMoment.prices 157) pk157.result = true := by decide +kernel
theorem ok157 : Done EdenMoment.prices 157 := ⟨Bundle0019.v5,pk157,check157⟩

private noncomputable def pk158 : Packet EdenMoment.prices 158 Bundle0019.v6 :=
  witness% EdenMoment.prices 158 Zone19.valid6 Bundle0019.v6
private theorem check158 : test 158 Bundle0019.v6 (EdenMoment.prices 158) pk158.result = true := by decide +kernel
theorem ok158 : Done EdenMoment.prices 158 := ⟨Bundle0019.v6,pk158,check158⟩

private noncomputable def pk159 : Packet EdenMoment.prices 159 Bundle0019.v7 :=
  witness% EdenMoment.prices 159 Zone19.valid7 Bundle0019.v7
private theorem check159 : test 159 Bundle0019.v7 (EdenMoment.prices 159) pk159.result = true := by decide +kernel
theorem ok159 : Done EdenMoment.prices 159 := ⟨Bundle0019.v7,pk159,check159⟩
theorem ready : Complete prices 156 160 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok156) (EdenMoment.single ok157)) (EdenMoment.merge (EdenMoment.single ok158) (EdenMoment.single ok159)))
end TiltSeg0039
#print axioms TiltSeg0039.ready
