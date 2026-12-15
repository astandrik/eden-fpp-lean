import TiltDB
import TiltImport
import Zone0486
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0972

private noncomputable def pk3888 : Packet EdenMoment.prices 3888 Bundle0486.v0 :=
  witness% EdenMoment.prices 3888 Zone486.valid0 Bundle0486.v0
private theorem check3888 : test 3888 Bundle0486.v0 (EdenMoment.prices 3888) pk3888.result = true := by decide +kernel
theorem ok3888 : Done EdenMoment.prices 3888 := ⟨Bundle0486.v0,pk3888,check3888⟩

private noncomputable def pk3889 : Packet EdenMoment.prices 3889 Bundle0486.v1 :=
  witness% EdenMoment.prices 3889 Zone486.valid1 Bundle0486.v1
private theorem check3889 : test 3889 Bundle0486.v1 (EdenMoment.prices 3889) pk3889.result = true := by decide +kernel
theorem ok3889 : Done EdenMoment.prices 3889 := ⟨Bundle0486.v1,pk3889,check3889⟩

private noncomputable def pk3890 : Packet EdenMoment.prices 3890 Bundle0486.v2 :=
  witness% EdenMoment.prices 3890 Zone486.valid2 Bundle0486.v2
private theorem check3890 : test 3890 Bundle0486.v2 (EdenMoment.prices 3890) pk3890.result = true := by decide +kernel
theorem ok3890 : Done EdenMoment.prices 3890 := ⟨Bundle0486.v2,pk3890,check3890⟩

private noncomputable def pk3891 : Packet EdenMoment.prices 3891 Bundle0486.v3 :=
  witness% EdenMoment.prices 3891 Zone486.valid3 Bundle0486.v3
private theorem check3891 : test 3891 Bundle0486.v3 (EdenMoment.prices 3891) pk3891.result = true := by decide +kernel
theorem ok3891 : Done EdenMoment.prices 3891 := ⟨Bundle0486.v3,pk3891,check3891⟩
theorem ready : Complete prices 3888 3892 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3888) (EdenMoment.single ok3889)) (EdenMoment.merge (EdenMoment.single ok3890) (EdenMoment.single ok3891)))
end TiltSeg0972
#print axioms TiltSeg0972.ready
