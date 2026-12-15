import TiltDB
import TiltImport
import Zone0111
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0222

private noncomputable def pk888 : Packet EdenMoment.prices 888 Bundle0111.v0 :=
  witness% EdenMoment.prices 888 Zone111.valid0 Bundle0111.v0
private theorem check888 : test 888 Bundle0111.v0 (EdenMoment.prices 888) pk888.result = true := by decide +kernel
theorem ok888 : Done EdenMoment.prices 888 := ⟨Bundle0111.v0,pk888,check888⟩

private noncomputable def pk889 : Packet EdenMoment.prices 889 Bundle0111.v1 :=
  witness% EdenMoment.prices 889 Zone111.valid1 Bundle0111.v1
private theorem check889 : test 889 Bundle0111.v1 (EdenMoment.prices 889) pk889.result = true := by decide +kernel
theorem ok889 : Done EdenMoment.prices 889 := ⟨Bundle0111.v1,pk889,check889⟩

private noncomputable def pk890 : Packet EdenMoment.prices 890 Bundle0111.v2 :=
  witness% EdenMoment.prices 890 Zone111.valid2 Bundle0111.v2
private theorem check890 : test 890 Bundle0111.v2 (EdenMoment.prices 890) pk890.result = true := by decide +kernel
theorem ok890 : Done EdenMoment.prices 890 := ⟨Bundle0111.v2,pk890,check890⟩

private noncomputable def pk891 : Packet EdenMoment.prices 891 Bundle0111.v3 :=
  witness% EdenMoment.prices 891 Zone111.valid3 Bundle0111.v3
private theorem check891 : test 891 Bundle0111.v3 (EdenMoment.prices 891) pk891.result = true := by decide +kernel
theorem ok891 : Done EdenMoment.prices 891 := ⟨Bundle0111.v3,pk891,check891⟩
theorem ready : Complete prices 888 892 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok888) (EdenMoment.single ok889)) (EdenMoment.merge (EdenMoment.single ok890) (EdenMoment.single ok891)))
end TiltSeg0222
#print axioms TiltSeg0222.ready
