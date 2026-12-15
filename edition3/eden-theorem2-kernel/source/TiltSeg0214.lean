import TiltDB
import TiltImport
import Zone0107
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0214

private noncomputable def pk856 : Packet EdenMoment.prices 856 Bundle0107.v0 :=
  witness% EdenMoment.prices 856 Zone107.valid0 Bundle0107.v0
private theorem check856 : test 856 Bundle0107.v0 (EdenMoment.prices 856) pk856.result = true := by decide +kernel
theorem ok856 : Done EdenMoment.prices 856 := ⟨Bundle0107.v0,pk856,check856⟩

private noncomputable def pk857 : Packet EdenMoment.prices 857 Bundle0107.v1 :=
  witness% EdenMoment.prices 857 Zone107.valid1 Bundle0107.v1
private theorem check857 : test 857 Bundle0107.v1 (EdenMoment.prices 857) pk857.result = true := by decide +kernel
theorem ok857 : Done EdenMoment.prices 857 := ⟨Bundle0107.v1,pk857,check857⟩

private noncomputable def pk858 : Packet EdenMoment.prices 858 Bundle0107.v2 :=
  witness% EdenMoment.prices 858 Zone107.valid2 Bundle0107.v2
private theorem check858 : test 858 Bundle0107.v2 (EdenMoment.prices 858) pk858.result = true := by decide +kernel
theorem ok858 : Done EdenMoment.prices 858 := ⟨Bundle0107.v2,pk858,check858⟩

private noncomputable def pk859 : Packet EdenMoment.prices 859 Bundle0107.v3 :=
  witness% EdenMoment.prices 859 Zone107.valid3 Bundle0107.v3
private theorem check859 : test 859 Bundle0107.v3 (EdenMoment.prices 859) pk859.result = true := by decide +kernel
theorem ok859 : Done EdenMoment.prices 859 := ⟨Bundle0107.v3,pk859,check859⟩
theorem ready : Complete prices 856 860 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok856) (EdenMoment.single ok857)) (EdenMoment.merge (EdenMoment.single ok858) (EdenMoment.single ok859)))
end TiltSeg0214
#print axioms TiltSeg0214.ready
