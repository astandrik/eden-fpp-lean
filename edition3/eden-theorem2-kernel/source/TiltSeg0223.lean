import TiltDB
import TiltImport
import Zone0111
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0223

private noncomputable def pk892 : Packet EdenMoment.prices 892 Bundle0111.v4 :=
  witness% EdenMoment.prices 892 Zone111.valid4 Bundle0111.v4
private theorem check892 : test 892 Bundle0111.v4 (EdenMoment.prices 892) pk892.result = true := by decide +kernel
theorem ok892 : Done EdenMoment.prices 892 := ⟨Bundle0111.v4,pk892,check892⟩

private noncomputable def pk893 : Packet EdenMoment.prices 893 Bundle0111.v5 :=
  witness% EdenMoment.prices 893 Zone111.valid5 Bundle0111.v5
private theorem check893 : test 893 Bundle0111.v5 (EdenMoment.prices 893) pk893.result = true := by decide +kernel
theorem ok893 : Done EdenMoment.prices 893 := ⟨Bundle0111.v5,pk893,check893⟩

private noncomputable def pk894 : Packet EdenMoment.prices 894 Bundle0111.v6 :=
  witness% EdenMoment.prices 894 Zone111.valid6 Bundle0111.v6
private theorem check894 : test 894 Bundle0111.v6 (EdenMoment.prices 894) pk894.result = true := by decide +kernel
theorem ok894 : Done EdenMoment.prices 894 := ⟨Bundle0111.v6,pk894,check894⟩

private noncomputable def pk895 : Packet EdenMoment.prices 895 Bundle0111.v7 :=
  witness% EdenMoment.prices 895 Zone111.valid7 Bundle0111.v7
private theorem check895 : test 895 Bundle0111.v7 (EdenMoment.prices 895) pk895.result = true := by decide +kernel
theorem ok895 : Done EdenMoment.prices 895 := ⟨Bundle0111.v7,pk895,check895⟩
theorem ready : Complete prices 892 896 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok892) (EdenMoment.single ok893)) (EdenMoment.merge (EdenMoment.single ok894) (EdenMoment.single ok895)))
end TiltSeg0223
#print axioms TiltSeg0223.ready
