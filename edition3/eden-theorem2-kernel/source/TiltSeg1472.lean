import TiltDB
import TiltImport
import Zone0736
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1472

private noncomputable def pk5888 : Packet EdenMoment.prices 5888 Bundle0736.v0 :=
  witness% EdenMoment.prices 5888 Zone736.valid0 Bundle0736.v0
private theorem check5888 : test 5888 Bundle0736.v0 (EdenMoment.prices 5888) pk5888.result = true := by decide +kernel
theorem ok5888 : Done EdenMoment.prices 5888 := ⟨Bundle0736.v0,pk5888,check5888⟩

private noncomputable def pk5889 : Packet EdenMoment.prices 5889 Bundle0736.v1 :=
  witness% EdenMoment.prices 5889 Zone736.valid1 Bundle0736.v1
private theorem check5889 : test 5889 Bundle0736.v1 (EdenMoment.prices 5889) pk5889.result = true := by decide +kernel
theorem ok5889 : Done EdenMoment.prices 5889 := ⟨Bundle0736.v1,pk5889,check5889⟩

private noncomputable def pk5890 : Packet EdenMoment.prices 5890 Bundle0736.v2 :=
  witness% EdenMoment.prices 5890 Zone736.valid2 Bundle0736.v2
private theorem check5890 : test 5890 Bundle0736.v2 (EdenMoment.prices 5890) pk5890.result = true := by decide +kernel
theorem ok5890 : Done EdenMoment.prices 5890 := ⟨Bundle0736.v2,pk5890,check5890⟩

private noncomputable def pk5891 : Packet EdenMoment.prices 5891 Bundle0736.v3 :=
  witness% EdenMoment.prices 5891 Zone736.valid3 Bundle0736.v3
private theorem check5891 : test 5891 Bundle0736.v3 (EdenMoment.prices 5891) pk5891.result = true := by decide +kernel
theorem ok5891 : Done EdenMoment.prices 5891 := ⟨Bundle0736.v3,pk5891,check5891⟩
theorem ready : Complete prices 5888 5892 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5888) (EdenMoment.single ok5889)) (EdenMoment.merge (EdenMoment.single ok5890) (EdenMoment.single ok5891)))
end TiltSeg1472
#print axioms TiltSeg1472.ready
