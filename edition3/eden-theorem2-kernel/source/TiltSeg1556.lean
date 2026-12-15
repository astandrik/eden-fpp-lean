import TiltDB
import TiltImport
import Zone0778
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1556

private noncomputable def pk6224 : Packet EdenMoment.prices 6224 Bundle0778.v0 :=
  witness% EdenMoment.prices 6224 Zone778.valid0 Bundle0778.v0
private theorem check6224 : test 6224 Bundle0778.v0 (EdenMoment.prices 6224) pk6224.result = true := by decide +kernel
theorem ok6224 : Done EdenMoment.prices 6224 := ⟨Bundle0778.v0,pk6224,check6224⟩

private noncomputable def pk6225 : Packet EdenMoment.prices 6225 Bundle0778.v1 :=
  witness% EdenMoment.prices 6225 Zone778.valid1 Bundle0778.v1
private theorem check6225 : test 6225 Bundle0778.v1 (EdenMoment.prices 6225) pk6225.result = true := by decide +kernel
theorem ok6225 : Done EdenMoment.prices 6225 := ⟨Bundle0778.v1,pk6225,check6225⟩

private noncomputable def pk6226 : Packet EdenMoment.prices 6226 Bundle0778.v2 :=
  witness% EdenMoment.prices 6226 Zone778.valid2 Bundle0778.v2
private theorem check6226 : test 6226 Bundle0778.v2 (EdenMoment.prices 6226) pk6226.result = true := by decide +kernel
theorem ok6226 : Done EdenMoment.prices 6226 := ⟨Bundle0778.v2,pk6226,check6226⟩

private noncomputable def pk6227 : Packet EdenMoment.prices 6227 Bundle0778.v3 :=
  witness% EdenMoment.prices 6227 Zone778.valid3 Bundle0778.v3
private theorem check6227 : test 6227 Bundle0778.v3 (EdenMoment.prices 6227) pk6227.result = true := by decide +kernel
theorem ok6227 : Done EdenMoment.prices 6227 := ⟨Bundle0778.v3,pk6227,check6227⟩
theorem ready : Complete prices 6224 6228 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6224) (EdenMoment.single ok6225)) (EdenMoment.merge (EdenMoment.single ok6226) (EdenMoment.single ok6227)))
end TiltSeg1556
#print axioms TiltSeg1556.ready
