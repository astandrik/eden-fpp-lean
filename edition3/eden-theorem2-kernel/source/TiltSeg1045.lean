import TiltDB
import TiltImport
import Zone0522
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1045

private noncomputable def pk4180 : Packet EdenMoment.prices 4180 Bundle0522.v4 :=
  witness% EdenMoment.prices 4180 Zone522.valid4 Bundle0522.v4
private theorem check4180 : test 4180 Bundle0522.v4 (EdenMoment.prices 4180) pk4180.result = true := by decide +kernel
theorem ok4180 : Done EdenMoment.prices 4180 := ⟨Bundle0522.v4,pk4180,check4180⟩

private noncomputable def pk4181 : Packet EdenMoment.prices 4181 Bundle0522.v5 :=
  witness% EdenMoment.prices 4181 Zone522.valid5 Bundle0522.v5
private theorem check4181 : test 4181 Bundle0522.v5 (EdenMoment.prices 4181) pk4181.result = true := by decide +kernel
theorem ok4181 : Done EdenMoment.prices 4181 := ⟨Bundle0522.v5,pk4181,check4181⟩

private noncomputable def pk4182 : Packet EdenMoment.prices 4182 Bundle0522.v6 :=
  witness% EdenMoment.prices 4182 Zone522.valid6 Bundle0522.v6
private theorem check4182 : test 4182 Bundle0522.v6 (EdenMoment.prices 4182) pk4182.result = true := by decide +kernel
theorem ok4182 : Done EdenMoment.prices 4182 := ⟨Bundle0522.v6,pk4182,check4182⟩

private noncomputable def pk4183 : Packet EdenMoment.prices 4183 Bundle0522.v7 :=
  witness% EdenMoment.prices 4183 Zone522.valid7 Bundle0522.v7
private theorem check4183 : test 4183 Bundle0522.v7 (EdenMoment.prices 4183) pk4183.result = true := by decide +kernel
theorem ok4183 : Done EdenMoment.prices 4183 := ⟨Bundle0522.v7,pk4183,check4183⟩
theorem ready : Complete prices 4180 4184 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4180) (EdenMoment.single ok4181)) (EdenMoment.merge (EdenMoment.single ok4182) (EdenMoment.single ok4183)))
end TiltSeg1045
#print axioms TiltSeg1045.ready
