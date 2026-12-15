import TiltDB
import TiltImport
import Zone0272
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0545

private noncomputable def pk2180 : Packet EdenMoment.prices 2180 Bundle0272.v4 :=
  witness% EdenMoment.prices 2180 Zone272.valid4 Bundle0272.v4
private theorem check2180 : test 2180 Bundle0272.v4 (EdenMoment.prices 2180) pk2180.result = true := by decide +kernel
theorem ok2180 : Done EdenMoment.prices 2180 := ⟨Bundle0272.v4,pk2180,check2180⟩

private noncomputable def pk2181 : Packet EdenMoment.prices 2181 Bundle0272.v5 :=
  witness% EdenMoment.prices 2181 Zone272.valid5 Bundle0272.v5
private theorem check2181 : test 2181 Bundle0272.v5 (EdenMoment.prices 2181) pk2181.result = true := by decide +kernel
theorem ok2181 : Done EdenMoment.prices 2181 := ⟨Bundle0272.v5,pk2181,check2181⟩

private noncomputable def pk2182 : Packet EdenMoment.prices 2182 Bundle0272.v6 :=
  witness% EdenMoment.prices 2182 Zone272.valid6 Bundle0272.v6
private theorem check2182 : test 2182 Bundle0272.v6 (EdenMoment.prices 2182) pk2182.result = true := by decide +kernel
theorem ok2182 : Done EdenMoment.prices 2182 := ⟨Bundle0272.v6,pk2182,check2182⟩

private noncomputable def pk2183 : Packet EdenMoment.prices 2183 Bundle0272.v7 :=
  witness% EdenMoment.prices 2183 Zone272.valid7 Bundle0272.v7
private theorem check2183 : test 2183 Bundle0272.v7 (EdenMoment.prices 2183) pk2183.result = true := by decide +kernel
theorem ok2183 : Done EdenMoment.prices 2183 := ⟨Bundle0272.v7,pk2183,check2183⟩
theorem ready : Complete prices 2180 2184 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2180) (EdenMoment.single ok2181)) (EdenMoment.merge (EdenMoment.single ok2182) (EdenMoment.single ok2183)))
end TiltSeg0545
#print axioms TiltSeg0545.ready
