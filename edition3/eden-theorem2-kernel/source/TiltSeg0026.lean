import TiltDB
import TiltImport
import Zone0013
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0026

private noncomputable def pk104 : Packet EdenMoment.prices 104 Bundle0013.v0 :=
  witness% EdenMoment.prices 104 Zone13.valid0 Bundle0013.v0
private theorem check104 : test 104 Bundle0013.v0 (EdenMoment.prices 104) pk104.result = true := by decide +kernel
theorem ok104 : Done EdenMoment.prices 104 := ⟨Bundle0013.v0,pk104,check104⟩

private noncomputable def pk105 : Packet EdenMoment.prices 105 Bundle0013.v1 :=
  witness% EdenMoment.prices 105 Zone13.valid1 Bundle0013.v1
private theorem check105 : test 105 Bundle0013.v1 (EdenMoment.prices 105) pk105.result = true := by decide +kernel
theorem ok105 : Done EdenMoment.prices 105 := ⟨Bundle0013.v1,pk105,check105⟩

private noncomputable def pk106 : Packet EdenMoment.prices 106 Bundle0013.v2 :=
  witness% EdenMoment.prices 106 Zone13.valid2 Bundle0013.v2
private theorem check106 : test 106 Bundle0013.v2 (EdenMoment.prices 106) pk106.result = true := by decide +kernel
theorem ok106 : Done EdenMoment.prices 106 := ⟨Bundle0013.v2,pk106,check106⟩

private noncomputable def pk107 : Packet EdenMoment.prices 107 Bundle0013.v3 :=
  witness% EdenMoment.prices 107 Zone13.valid3 Bundle0013.v3
private theorem check107 : test 107 Bundle0013.v3 (EdenMoment.prices 107) pk107.result = true := by decide +kernel
theorem ok107 : Done EdenMoment.prices 107 := ⟨Bundle0013.v3,pk107,check107⟩
theorem ready : Complete prices 104 108 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok104) (EdenMoment.single ok105)) (EdenMoment.merge (EdenMoment.single ok106) (EdenMoment.single ok107)))
end TiltSeg0026
#print axioms TiltSeg0026.ready
