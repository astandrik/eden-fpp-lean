import TiltDB
import TiltImport
import Zone0624
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1248

private noncomputable def pk4992 : Packet EdenMoment.prices 4992 Bundle0624.v0 :=
  witness% EdenMoment.prices 4992 Zone624.valid0 Bundle0624.v0
private theorem check4992 : test 4992 Bundle0624.v0 (EdenMoment.prices 4992) pk4992.result = true := by decide +kernel
theorem ok4992 : Done EdenMoment.prices 4992 := ⟨Bundle0624.v0,pk4992,check4992⟩

private noncomputable def pk4993 : Packet EdenMoment.prices 4993 Bundle0624.v1 :=
  witness% EdenMoment.prices 4993 Zone624.valid1 Bundle0624.v1
private theorem check4993 : test 4993 Bundle0624.v1 (EdenMoment.prices 4993) pk4993.result = true := by decide +kernel
theorem ok4993 : Done EdenMoment.prices 4993 := ⟨Bundle0624.v1,pk4993,check4993⟩

private noncomputable def pk4994 : Packet EdenMoment.prices 4994 Bundle0624.v2 :=
  witness% EdenMoment.prices 4994 Zone624.valid2 Bundle0624.v2
private theorem check4994 : test 4994 Bundle0624.v2 (EdenMoment.prices 4994) pk4994.result = true := by decide +kernel
theorem ok4994 : Done EdenMoment.prices 4994 := ⟨Bundle0624.v2,pk4994,check4994⟩

private noncomputable def pk4995 : Packet EdenMoment.prices 4995 Bundle0624.v3 :=
  witness% EdenMoment.prices 4995 Zone624.valid3 Bundle0624.v3
private theorem check4995 : test 4995 Bundle0624.v3 (EdenMoment.prices 4995) pk4995.result = true := by decide +kernel
theorem ok4995 : Done EdenMoment.prices 4995 := ⟨Bundle0624.v3,pk4995,check4995⟩
theorem ready : Complete prices 4992 4996 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4992) (EdenMoment.single ok4993)) (EdenMoment.merge (EdenMoment.single ok4994) (EdenMoment.single ok4995)))
end TiltSeg1248
#print axioms TiltSeg1248.ready
