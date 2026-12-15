import TiltDB
import TiltImport
import Zone0749
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1498

private noncomputable def pk5992 : Packet EdenMoment.prices 5992 Bundle0749.v0 :=
  witness% EdenMoment.prices 5992 Zone749.valid0 Bundle0749.v0
private theorem check5992 : test 5992 Bundle0749.v0 (EdenMoment.prices 5992) pk5992.result = true := by decide +kernel
theorem ok5992 : Done EdenMoment.prices 5992 := ⟨Bundle0749.v0,pk5992,check5992⟩

private noncomputable def pk5993 : Packet EdenMoment.prices 5993 Bundle0749.v1 :=
  witness% EdenMoment.prices 5993 Zone749.valid1 Bundle0749.v1
private theorem check5993 : test 5993 Bundle0749.v1 (EdenMoment.prices 5993) pk5993.result = true := by decide +kernel
theorem ok5993 : Done EdenMoment.prices 5993 := ⟨Bundle0749.v1,pk5993,check5993⟩

private noncomputable def pk5994 : Packet EdenMoment.prices 5994 Bundle0749.v2 :=
  witness% EdenMoment.prices 5994 Zone749.valid2 Bundle0749.v2
private theorem check5994 : test 5994 Bundle0749.v2 (EdenMoment.prices 5994) pk5994.result = true := by decide +kernel
theorem ok5994 : Done EdenMoment.prices 5994 := ⟨Bundle0749.v2,pk5994,check5994⟩

private noncomputable def pk5995 : Packet EdenMoment.prices 5995 Bundle0749.v3 :=
  witness% EdenMoment.prices 5995 Zone749.valid3 Bundle0749.v3
private theorem check5995 : test 5995 Bundle0749.v3 (EdenMoment.prices 5995) pk5995.result = true := by decide +kernel
theorem ok5995 : Done EdenMoment.prices 5995 := ⟨Bundle0749.v3,pk5995,check5995⟩
theorem ready : Complete prices 5992 5996 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5992) (EdenMoment.single ok5993)) (EdenMoment.merge (EdenMoment.single ok5994) (EdenMoment.single ok5995)))
end TiltSeg1498
#print axioms TiltSeg1498.ready
