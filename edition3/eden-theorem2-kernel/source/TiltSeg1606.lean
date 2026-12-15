import TiltDB
import TiltImport
import Zone0803
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1606

private noncomputable def pk6424 : Packet EdenMoment.prices 6424 Bundle0803.v0 :=
  witness% EdenMoment.prices 6424 Zone803.valid0 Bundle0803.v0
private theorem check6424 : test 6424 Bundle0803.v0 (EdenMoment.prices 6424) pk6424.result = true := by decide +kernel
theorem ok6424 : Done EdenMoment.prices 6424 := ⟨Bundle0803.v0,pk6424,check6424⟩

private noncomputable def pk6425 : Packet EdenMoment.prices 6425 Bundle0803.v1 :=
  witness% EdenMoment.prices 6425 Zone803.valid1 Bundle0803.v1
private theorem check6425 : test 6425 Bundle0803.v1 (EdenMoment.prices 6425) pk6425.result = true := by decide +kernel
theorem ok6425 : Done EdenMoment.prices 6425 := ⟨Bundle0803.v1,pk6425,check6425⟩

private noncomputable def pk6426 : Packet EdenMoment.prices 6426 Bundle0803.v2 :=
  witness% EdenMoment.prices 6426 Zone803.valid2 Bundle0803.v2
private theorem check6426 : test 6426 Bundle0803.v2 (EdenMoment.prices 6426) pk6426.result = true := by decide +kernel
theorem ok6426 : Done EdenMoment.prices 6426 := ⟨Bundle0803.v2,pk6426,check6426⟩

private noncomputable def pk6427 : Packet EdenMoment.prices 6427 Bundle0803.v3 :=
  witness% EdenMoment.prices 6427 Zone803.valid3 Bundle0803.v3
private theorem check6427 : test 6427 Bundle0803.v3 (EdenMoment.prices 6427) pk6427.result = true := by decide +kernel
theorem ok6427 : Done EdenMoment.prices 6427 := ⟨Bundle0803.v3,pk6427,check6427⟩
theorem ready : Complete prices 6424 6428 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6424) (EdenMoment.single ok6425)) (EdenMoment.merge (EdenMoment.single ok6426) (EdenMoment.single ok6427)))
end TiltSeg1606
#print axioms TiltSeg1606.ready
