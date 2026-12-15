import TiltDB
import TiltImport
import Zone0288
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0577

private noncomputable def pk2308 : Packet EdenMoment.prices 2308 Bundle0288.v4 :=
  witness% EdenMoment.prices 2308 Zone288.valid4 Bundle0288.v4
private theorem check2308 : test 2308 Bundle0288.v4 (EdenMoment.prices 2308) pk2308.result = true := by decide +kernel
theorem ok2308 : Done EdenMoment.prices 2308 := ⟨Bundle0288.v4,pk2308,check2308⟩

private noncomputable def pk2309 : Packet EdenMoment.prices 2309 Bundle0288.v5 :=
  witness% EdenMoment.prices 2309 Zone288.valid5 Bundle0288.v5
private theorem check2309 : test 2309 Bundle0288.v5 (EdenMoment.prices 2309) pk2309.result = true := by decide +kernel
theorem ok2309 : Done EdenMoment.prices 2309 := ⟨Bundle0288.v5,pk2309,check2309⟩

private noncomputable def pk2310 : Packet EdenMoment.prices 2310 Bundle0288.v6 :=
  witness% EdenMoment.prices 2310 Zone288.valid6 Bundle0288.v6
private theorem check2310 : test 2310 Bundle0288.v6 (EdenMoment.prices 2310) pk2310.result = true := by decide +kernel
theorem ok2310 : Done EdenMoment.prices 2310 := ⟨Bundle0288.v6,pk2310,check2310⟩

private noncomputable def pk2311 : Packet EdenMoment.prices 2311 Bundle0288.v7 :=
  witness% EdenMoment.prices 2311 Zone288.valid7 Bundle0288.v7
private theorem check2311 : test 2311 Bundle0288.v7 (EdenMoment.prices 2311) pk2311.result = true := by decide +kernel
theorem ok2311 : Done EdenMoment.prices 2311 := ⟨Bundle0288.v7,pk2311,check2311⟩
theorem ready : Complete prices 2308 2312 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2308) (EdenMoment.single ok2309)) (EdenMoment.merge (EdenMoment.single ok2310) (EdenMoment.single ok2311)))
end TiltSeg0577
#print axioms TiltSeg0577.ready
