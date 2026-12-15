import TiltDB
import TiltImport
import Zone0124
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0248

private noncomputable def pk992 : Packet EdenMoment.prices 992 Bundle0124.v0 :=
  witness% EdenMoment.prices 992 Zone124.valid0 Bundle0124.v0
private theorem check992 : test 992 Bundle0124.v0 (EdenMoment.prices 992) pk992.result = true := by decide +kernel
theorem ok992 : Done EdenMoment.prices 992 := ⟨Bundle0124.v0,pk992,check992⟩

private noncomputable def pk993 : Packet EdenMoment.prices 993 Bundle0124.v1 :=
  witness% EdenMoment.prices 993 Zone124.valid1 Bundle0124.v1
private theorem check993 : test 993 Bundle0124.v1 (EdenMoment.prices 993) pk993.result = true := by decide +kernel
theorem ok993 : Done EdenMoment.prices 993 := ⟨Bundle0124.v1,pk993,check993⟩

private noncomputable def pk994 : Packet EdenMoment.prices 994 Bundle0124.v2 :=
  witness% EdenMoment.prices 994 Zone124.valid2 Bundle0124.v2
private theorem check994 : test 994 Bundle0124.v2 (EdenMoment.prices 994) pk994.result = true := by decide +kernel
theorem ok994 : Done EdenMoment.prices 994 := ⟨Bundle0124.v2,pk994,check994⟩

private noncomputable def pk995 : Packet EdenMoment.prices 995 Bundle0124.v3 :=
  witness% EdenMoment.prices 995 Zone124.valid3 Bundle0124.v3
private theorem check995 : test 995 Bundle0124.v3 (EdenMoment.prices 995) pk995.result = true := by decide +kernel
theorem ok995 : Done EdenMoment.prices 995 := ⟨Bundle0124.v3,pk995,check995⟩
theorem ready : Complete prices 992 996 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok992) (EdenMoment.single ok993)) (EdenMoment.merge (EdenMoment.single ok994) (EdenMoment.single ok995)))
end TiltSeg0248
#print axioms TiltSeg0248.ready
