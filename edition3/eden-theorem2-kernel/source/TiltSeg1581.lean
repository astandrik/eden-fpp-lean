import TiltDB
import TiltImport
import Zone0790
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1581

private noncomputable def pk6324 : Packet EdenMoment.prices 6324 Bundle0790.v4 :=
  witness% EdenMoment.prices 6324 Zone790.valid4 Bundle0790.v4
private theorem check6324 : test 6324 Bundle0790.v4 (EdenMoment.prices 6324) pk6324.result = true := by decide +kernel
theorem ok6324 : Done EdenMoment.prices 6324 := ⟨Bundle0790.v4,pk6324,check6324⟩

private noncomputable def pk6325 : Packet EdenMoment.prices 6325 Bundle0790.v5 :=
  witness% EdenMoment.prices 6325 Zone790.valid5 Bundle0790.v5
private theorem check6325 : test 6325 Bundle0790.v5 (EdenMoment.prices 6325) pk6325.result = true := by decide +kernel
theorem ok6325 : Done EdenMoment.prices 6325 := ⟨Bundle0790.v5,pk6325,check6325⟩

private noncomputable def pk6326 : Packet EdenMoment.prices 6326 Bundle0790.v6 :=
  witness% EdenMoment.prices 6326 Zone790.valid6 Bundle0790.v6
private theorem check6326 : test 6326 Bundle0790.v6 (EdenMoment.prices 6326) pk6326.result = true := by decide +kernel
theorem ok6326 : Done EdenMoment.prices 6326 := ⟨Bundle0790.v6,pk6326,check6326⟩

private noncomputable def pk6327 : Packet EdenMoment.prices 6327 Bundle0790.v7 :=
  witness% EdenMoment.prices 6327 Zone790.valid7 Bundle0790.v7
private theorem check6327 : test 6327 Bundle0790.v7 (EdenMoment.prices 6327) pk6327.result = true := by decide +kernel
theorem ok6327 : Done EdenMoment.prices 6327 := ⟨Bundle0790.v7,pk6327,check6327⟩
theorem ready : Complete prices 6324 6328 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6324) (EdenMoment.single ok6325)) (EdenMoment.merge (EdenMoment.single ok6326) (EdenMoment.single ok6327)))
end TiltSeg1581
#print axioms TiltSeg1581.ready
