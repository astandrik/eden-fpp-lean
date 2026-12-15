import TiltDB
import TiltImport
import Zone0736
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1473

private noncomputable def pk5892 : Packet EdenMoment.prices 5892 Bundle0736.v4 :=
  witness% EdenMoment.prices 5892 Zone736.valid4 Bundle0736.v4
private theorem check5892 : test 5892 Bundle0736.v4 (EdenMoment.prices 5892) pk5892.result = true := by decide +kernel
theorem ok5892 : Done EdenMoment.prices 5892 := ⟨Bundle0736.v4,pk5892,check5892⟩

private noncomputable def pk5893 : Packet EdenMoment.prices 5893 Bundle0736.v5 :=
  witness% EdenMoment.prices 5893 Zone736.valid5 Bundle0736.v5
private theorem check5893 : test 5893 Bundle0736.v5 (EdenMoment.prices 5893) pk5893.result = true := by decide +kernel
theorem ok5893 : Done EdenMoment.prices 5893 := ⟨Bundle0736.v5,pk5893,check5893⟩

private noncomputable def pk5894 : Packet EdenMoment.prices 5894 Bundle0736.v6 :=
  witness% EdenMoment.prices 5894 Zone736.valid6 Bundle0736.v6
private theorem check5894 : test 5894 Bundle0736.v6 (EdenMoment.prices 5894) pk5894.result = true := by decide +kernel
theorem ok5894 : Done EdenMoment.prices 5894 := ⟨Bundle0736.v6,pk5894,check5894⟩

private noncomputable def pk5895 : Packet EdenMoment.prices 5895 Bundle0736.v7 :=
  witness% EdenMoment.prices 5895 Zone736.valid7 Bundle0736.v7
private theorem check5895 : test 5895 Bundle0736.v7 (EdenMoment.prices 5895) pk5895.result = true := by decide +kernel
theorem ok5895 : Done EdenMoment.prices 5895 := ⟨Bundle0736.v7,pk5895,check5895⟩
theorem ready : Complete prices 5892 5896 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5892) (EdenMoment.single ok5893)) (EdenMoment.merge (EdenMoment.single ok5894) (EdenMoment.single ok5895)))
end TiltSeg1473
#print axioms TiltSeg1473.ready
