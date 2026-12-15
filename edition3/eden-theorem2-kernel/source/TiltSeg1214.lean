import TiltDB
import TiltImport
import Zone0607
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1214

private noncomputable def pk4856 : Packet EdenMoment.prices 4856 Bundle0607.v0 :=
  witness% EdenMoment.prices 4856 Zone607.valid0 Bundle0607.v0
private theorem check4856 : test 4856 Bundle0607.v0 (EdenMoment.prices 4856) pk4856.result = true := by decide +kernel
theorem ok4856 : Done EdenMoment.prices 4856 := ⟨Bundle0607.v0,pk4856,check4856⟩

private noncomputable def pk4857 : Packet EdenMoment.prices 4857 Bundle0607.v1 :=
  witness% EdenMoment.prices 4857 Zone607.valid1 Bundle0607.v1
private theorem check4857 : test 4857 Bundle0607.v1 (EdenMoment.prices 4857) pk4857.result = true := by decide +kernel
theorem ok4857 : Done EdenMoment.prices 4857 := ⟨Bundle0607.v1,pk4857,check4857⟩

private noncomputable def pk4858 : Packet EdenMoment.prices 4858 Bundle0607.v2 :=
  witness% EdenMoment.prices 4858 Zone607.valid2 Bundle0607.v2
private theorem check4858 : test 4858 Bundle0607.v2 (EdenMoment.prices 4858) pk4858.result = true := by decide +kernel
theorem ok4858 : Done EdenMoment.prices 4858 := ⟨Bundle0607.v2,pk4858,check4858⟩

private noncomputable def pk4859 : Packet EdenMoment.prices 4859 Bundle0607.v3 :=
  witness% EdenMoment.prices 4859 Zone607.valid3 Bundle0607.v3
private theorem check4859 : test 4859 Bundle0607.v3 (EdenMoment.prices 4859) pk4859.result = true := by decide +kernel
theorem ok4859 : Done EdenMoment.prices 4859 := ⟨Bundle0607.v3,pk4859,check4859⟩
theorem ready : Complete prices 4856 4860 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4856) (EdenMoment.single ok4857)) (EdenMoment.merge (EdenMoment.single ok4858) (EdenMoment.single ok4859)))
end TiltSeg1214
#print axioms TiltSeg1214.ready
