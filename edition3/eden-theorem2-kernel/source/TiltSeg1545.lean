import TiltDB
import TiltImport
import Zone0772
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1545

private noncomputable def pk6180 : Packet EdenMoment.prices 6180 Bundle0772.v4 :=
  witness% EdenMoment.prices 6180 Zone772.valid4 Bundle0772.v4
private theorem check6180 : test 6180 Bundle0772.v4 (EdenMoment.prices 6180) pk6180.result = true := by decide +kernel
theorem ok6180 : Done EdenMoment.prices 6180 := ⟨Bundle0772.v4,pk6180,check6180⟩

private noncomputable def pk6181 : Packet EdenMoment.prices 6181 Bundle0772.v5 :=
  witness% EdenMoment.prices 6181 Zone772.valid5 Bundle0772.v5
private theorem check6181 : test 6181 Bundle0772.v5 (EdenMoment.prices 6181) pk6181.result = true := by decide +kernel
theorem ok6181 : Done EdenMoment.prices 6181 := ⟨Bundle0772.v5,pk6181,check6181⟩

private noncomputable def pk6182 : Packet EdenMoment.prices 6182 Bundle0772.v6 :=
  witness% EdenMoment.prices 6182 Zone772.valid6 Bundle0772.v6
private theorem check6182 : test 6182 Bundle0772.v6 (EdenMoment.prices 6182) pk6182.result = true := by decide +kernel
theorem ok6182 : Done EdenMoment.prices 6182 := ⟨Bundle0772.v6,pk6182,check6182⟩

private noncomputable def pk6183 : Packet EdenMoment.prices 6183 Bundle0772.v7 :=
  witness% EdenMoment.prices 6183 Zone772.valid7 Bundle0772.v7
private theorem check6183 : test 6183 Bundle0772.v7 (EdenMoment.prices 6183) pk6183.result = true := by decide +kernel
theorem ok6183 : Done EdenMoment.prices 6183 := ⟨Bundle0772.v7,pk6183,check6183⟩
theorem ready : Complete prices 6180 6184 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6180) (EdenMoment.single ok6181)) (EdenMoment.merge (EdenMoment.single ok6182) (EdenMoment.single ok6183)))
end TiltSeg1545
#print axioms TiltSeg1545.ready
