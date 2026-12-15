import TiltDB
import TiltImport
import Zone0630
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1260

private noncomputable def pk5040 : Packet EdenMoment.prices 5040 Bundle0630.v0 :=
  witness% EdenMoment.prices 5040 Zone630.valid0 Bundle0630.v0
private theorem check5040 : test 5040 Bundle0630.v0 (EdenMoment.prices 5040) pk5040.result = true := by decide +kernel
theorem ok5040 : Done EdenMoment.prices 5040 := ⟨Bundle0630.v0,pk5040,check5040⟩

private noncomputable def pk5041 : Packet EdenMoment.prices 5041 Bundle0630.v1 :=
  witness% EdenMoment.prices 5041 Zone630.valid1 Bundle0630.v1
private theorem check5041 : test 5041 Bundle0630.v1 (EdenMoment.prices 5041) pk5041.result = true := by decide +kernel
theorem ok5041 : Done EdenMoment.prices 5041 := ⟨Bundle0630.v1,pk5041,check5041⟩

private noncomputable def pk5042 : Packet EdenMoment.prices 5042 Bundle0630.v2 :=
  witness% EdenMoment.prices 5042 Zone630.valid2 Bundle0630.v2
private theorem check5042 : test 5042 Bundle0630.v2 (EdenMoment.prices 5042) pk5042.result = true := by decide +kernel
theorem ok5042 : Done EdenMoment.prices 5042 := ⟨Bundle0630.v2,pk5042,check5042⟩

private noncomputable def pk5043 : Packet EdenMoment.prices 5043 Bundle0630.v3 :=
  witness% EdenMoment.prices 5043 Zone630.valid3 Bundle0630.v3
private theorem check5043 : test 5043 Bundle0630.v3 (EdenMoment.prices 5043) pk5043.result = true := by decide +kernel
theorem ok5043 : Done EdenMoment.prices 5043 := ⟨Bundle0630.v3,pk5043,check5043⟩
theorem ready : Complete prices 5040 5044 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5040) (EdenMoment.single ok5041)) (EdenMoment.merge (EdenMoment.single ok5042) (EdenMoment.single ok5043)))
end TiltSeg1260
#print axioms TiltSeg1260.ready
