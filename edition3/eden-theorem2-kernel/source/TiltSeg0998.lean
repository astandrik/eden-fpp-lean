import TiltDB
import TiltImport
import Zone0499
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0998

private noncomputable def pk3992 : Packet EdenMoment.prices 3992 Bundle0499.v0 :=
  witness% EdenMoment.prices 3992 Zone499.valid0 Bundle0499.v0
private theorem check3992 : test 3992 Bundle0499.v0 (EdenMoment.prices 3992) pk3992.result = true := by decide +kernel
theorem ok3992 : Done EdenMoment.prices 3992 := ⟨Bundle0499.v0,pk3992,check3992⟩

private noncomputable def pk3993 : Packet EdenMoment.prices 3993 Bundle0499.v1 :=
  witness% EdenMoment.prices 3993 Zone499.valid1 Bundle0499.v1
private theorem check3993 : test 3993 Bundle0499.v1 (EdenMoment.prices 3993) pk3993.result = true := by decide +kernel
theorem ok3993 : Done EdenMoment.prices 3993 := ⟨Bundle0499.v1,pk3993,check3993⟩

private noncomputable def pk3994 : Packet EdenMoment.prices 3994 Bundle0499.v2 :=
  witness% EdenMoment.prices 3994 Zone499.valid2 Bundle0499.v2
private theorem check3994 : test 3994 Bundle0499.v2 (EdenMoment.prices 3994) pk3994.result = true := by decide +kernel
theorem ok3994 : Done EdenMoment.prices 3994 := ⟨Bundle0499.v2,pk3994,check3994⟩

private noncomputable def pk3995 : Packet EdenMoment.prices 3995 Bundle0499.v3 :=
  witness% EdenMoment.prices 3995 Zone499.valid3 Bundle0499.v3
private theorem check3995 : test 3995 Bundle0499.v3 (EdenMoment.prices 3995) pk3995.result = true := by decide +kernel
theorem ok3995 : Done EdenMoment.prices 3995 := ⟨Bundle0499.v3,pk3995,check3995⟩
theorem ready : Complete prices 3992 3996 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3992) (EdenMoment.single ok3993)) (EdenMoment.merge (EdenMoment.single ok3994) (EdenMoment.single ok3995)))
end TiltSeg0998
#print axioms TiltSeg0998.ready
