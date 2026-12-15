import TiltDB
import TiltImport
import Zone0374
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0748

private noncomputable def pk2992 : Packet EdenMoment.prices 2992 Bundle0374.v0 :=
  witness% EdenMoment.prices 2992 Zone374.valid0 Bundle0374.v0
private theorem check2992 : test 2992 Bundle0374.v0 (EdenMoment.prices 2992) pk2992.result = true := by decide +kernel
theorem ok2992 : Done EdenMoment.prices 2992 := ⟨Bundle0374.v0,pk2992,check2992⟩

private noncomputable def pk2993 : Packet EdenMoment.prices 2993 Bundle0374.v1 :=
  witness% EdenMoment.prices 2993 Zone374.valid1 Bundle0374.v1
private theorem check2993 : test 2993 Bundle0374.v1 (EdenMoment.prices 2993) pk2993.result = true := by decide +kernel
theorem ok2993 : Done EdenMoment.prices 2993 := ⟨Bundle0374.v1,pk2993,check2993⟩

private noncomputable def pk2994 : Packet EdenMoment.prices 2994 Bundle0374.v2 :=
  witness% EdenMoment.prices 2994 Zone374.valid2 Bundle0374.v2
private theorem check2994 : test 2994 Bundle0374.v2 (EdenMoment.prices 2994) pk2994.result = true := by decide +kernel
theorem ok2994 : Done EdenMoment.prices 2994 := ⟨Bundle0374.v2,pk2994,check2994⟩

private noncomputable def pk2995 : Packet EdenMoment.prices 2995 Bundle0374.v3 :=
  witness% EdenMoment.prices 2995 Zone374.valid3 Bundle0374.v3
private theorem check2995 : test 2995 Bundle0374.v3 (EdenMoment.prices 2995) pk2995.result = true := by decide +kernel
theorem ok2995 : Done EdenMoment.prices 2995 := ⟨Bundle0374.v3,pk2995,check2995⟩
theorem ready : Complete prices 2992 2996 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2992) (EdenMoment.single ok2993)) (EdenMoment.merge (EdenMoment.single ok2994) (EdenMoment.single ok2995)))
end TiltSeg0748
#print axioms TiltSeg0748.ready
