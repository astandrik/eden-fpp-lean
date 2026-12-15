import TiltDB
import TiltImport
import Zone0485
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0970

private noncomputable def pk3880 : Packet EdenMoment.prices 3880 Bundle0485.v0 :=
  witness% EdenMoment.prices 3880 Zone485.valid0 Bundle0485.v0
private theorem check3880 : test 3880 Bundle0485.v0 (EdenMoment.prices 3880) pk3880.result = true := by decide +kernel
theorem ok3880 : Done EdenMoment.prices 3880 := ⟨Bundle0485.v0,pk3880,check3880⟩

private noncomputable def pk3881 : Packet EdenMoment.prices 3881 Bundle0485.v1 :=
  witness% EdenMoment.prices 3881 Zone485.valid1 Bundle0485.v1
private theorem check3881 : test 3881 Bundle0485.v1 (EdenMoment.prices 3881) pk3881.result = true := by decide +kernel
theorem ok3881 : Done EdenMoment.prices 3881 := ⟨Bundle0485.v1,pk3881,check3881⟩

private noncomputable def pk3882 : Packet EdenMoment.prices 3882 Bundle0485.v2 :=
  witness% EdenMoment.prices 3882 Zone485.valid2 Bundle0485.v2
private theorem check3882 : test 3882 Bundle0485.v2 (EdenMoment.prices 3882) pk3882.result = true := by decide +kernel
theorem ok3882 : Done EdenMoment.prices 3882 := ⟨Bundle0485.v2,pk3882,check3882⟩

private noncomputable def pk3883 : Packet EdenMoment.prices 3883 Bundle0485.v3 :=
  witness% EdenMoment.prices 3883 Zone485.valid3 Bundle0485.v3
private theorem check3883 : test 3883 Bundle0485.v3 (EdenMoment.prices 3883) pk3883.result = true := by decide +kernel
theorem ok3883 : Done EdenMoment.prices 3883 := ⟨Bundle0485.v3,pk3883,check3883⟩
theorem ready : Complete prices 3880 3884 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3880) (EdenMoment.single ok3881)) (EdenMoment.merge (EdenMoment.single ok3882) (EdenMoment.single ok3883)))
end TiltSeg0970
#print axioms TiltSeg0970.ready
