import TiltDB
import TiltImport
import Zone0611
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1223

private noncomputable def pk4892 : Packet EdenMoment.prices 4892 Bundle0611.v4 :=
  witness% EdenMoment.prices 4892 Zone611.valid4 Bundle0611.v4
private theorem check4892 : test 4892 Bundle0611.v4 (EdenMoment.prices 4892) pk4892.result = true := by decide +kernel
theorem ok4892 : Done EdenMoment.prices 4892 := ⟨Bundle0611.v4,pk4892,check4892⟩

private noncomputable def pk4893 : Packet EdenMoment.prices 4893 Bundle0611.v5 :=
  witness% EdenMoment.prices 4893 Zone611.valid5 Bundle0611.v5
private theorem check4893 : test 4893 Bundle0611.v5 (EdenMoment.prices 4893) pk4893.result = true := by decide +kernel
theorem ok4893 : Done EdenMoment.prices 4893 := ⟨Bundle0611.v5,pk4893,check4893⟩

private noncomputable def pk4894 : Packet EdenMoment.prices 4894 Bundle0611.v6 :=
  witness% EdenMoment.prices 4894 Zone611.valid6 Bundle0611.v6
private theorem check4894 : test 4894 Bundle0611.v6 (EdenMoment.prices 4894) pk4894.result = true := by decide +kernel
theorem ok4894 : Done EdenMoment.prices 4894 := ⟨Bundle0611.v6,pk4894,check4894⟩

private noncomputable def pk4895 : Packet EdenMoment.prices 4895 Bundle0611.v7 :=
  witness% EdenMoment.prices 4895 Zone611.valid7 Bundle0611.v7
private theorem check4895 : test 4895 Bundle0611.v7 (EdenMoment.prices 4895) pk4895.result = true := by decide +kernel
theorem ok4895 : Done EdenMoment.prices 4895 := ⟨Bundle0611.v7,pk4895,check4895⟩
theorem ready : Complete prices 4892 4896 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4892) (EdenMoment.single ok4893)) (EdenMoment.merge (EdenMoment.single ok4894) (EdenMoment.single ok4895)))
end TiltSeg1223
#print axioms TiltSeg1223.ready
