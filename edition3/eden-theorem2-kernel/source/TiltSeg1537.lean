import TiltDB
import TiltImport
import Zone0768
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1537

private noncomputable def pk6148 : Packet EdenMoment.prices 6148 Bundle0768.v4 :=
  witness% EdenMoment.prices 6148 Zone768.valid4 Bundle0768.v4
private theorem check6148 : test 6148 Bundle0768.v4 (EdenMoment.prices 6148) pk6148.result = true := by decide +kernel
theorem ok6148 : Done EdenMoment.prices 6148 := ⟨Bundle0768.v4,pk6148,check6148⟩

private noncomputable def pk6149 : Packet EdenMoment.prices 6149 Bundle0768.v5 :=
  witness% EdenMoment.prices 6149 Zone768.valid5 Bundle0768.v5
private theorem check6149 : test 6149 Bundle0768.v5 (EdenMoment.prices 6149) pk6149.result = true := by decide +kernel
theorem ok6149 : Done EdenMoment.prices 6149 := ⟨Bundle0768.v5,pk6149,check6149⟩

private noncomputable def pk6150 : Packet EdenMoment.prices 6150 Bundle0768.v6 :=
  witness% EdenMoment.prices 6150 Zone768.valid6 Bundle0768.v6
private theorem check6150 : test 6150 Bundle0768.v6 (EdenMoment.prices 6150) pk6150.result = true := by decide +kernel
theorem ok6150 : Done EdenMoment.prices 6150 := ⟨Bundle0768.v6,pk6150,check6150⟩

private noncomputable def pk6151 : Packet EdenMoment.prices 6151 Bundle0768.v7 :=
  witness% EdenMoment.prices 6151 Zone768.valid7 Bundle0768.v7
private theorem check6151 : test 6151 Bundle0768.v7 (EdenMoment.prices 6151) pk6151.result = true := by decide +kernel
theorem ok6151 : Done EdenMoment.prices 6151 := ⟨Bundle0768.v7,pk6151,check6151⟩
theorem ready : Complete prices 6148 6152 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6148) (EdenMoment.single ok6149)) (EdenMoment.merge (EdenMoment.single ok6150) (EdenMoment.single ok6151)))
end TiltSeg1537
#print axioms TiltSeg1537.ready
