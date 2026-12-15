import TiltDB
import TiltImport
import Zone0382
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0764

private noncomputable def pk3056 : Packet EdenMoment.prices 3056 Bundle0382.v0 :=
  witness% EdenMoment.prices 3056 Zone382.valid0 Bundle0382.v0
private theorem check3056 : test 3056 Bundle0382.v0 (EdenMoment.prices 3056) pk3056.result = true := by decide +kernel
theorem ok3056 : Done EdenMoment.prices 3056 := ⟨Bundle0382.v0,pk3056,check3056⟩

private noncomputable def pk3057 : Packet EdenMoment.prices 3057 Bundle0382.v1 :=
  witness% EdenMoment.prices 3057 Zone382.valid1 Bundle0382.v1
private theorem check3057 : test 3057 Bundle0382.v1 (EdenMoment.prices 3057) pk3057.result = true := by decide +kernel
theorem ok3057 : Done EdenMoment.prices 3057 := ⟨Bundle0382.v1,pk3057,check3057⟩

private noncomputable def pk3058 : Packet EdenMoment.prices 3058 Bundle0382.v2 :=
  witness% EdenMoment.prices 3058 Zone382.valid2 Bundle0382.v2
private theorem check3058 : test 3058 Bundle0382.v2 (EdenMoment.prices 3058) pk3058.result = true := by decide +kernel
theorem ok3058 : Done EdenMoment.prices 3058 := ⟨Bundle0382.v2,pk3058,check3058⟩

private noncomputable def pk3059 : Packet EdenMoment.prices 3059 Bundle0382.v3 :=
  witness% EdenMoment.prices 3059 Zone382.valid3 Bundle0382.v3
private theorem check3059 : test 3059 Bundle0382.v3 (EdenMoment.prices 3059) pk3059.result = true := by decide +kernel
theorem ok3059 : Done EdenMoment.prices 3059 := ⟨Bundle0382.v3,pk3059,check3059⟩
theorem ready : Complete prices 3056 3060 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3056) (EdenMoment.single ok3057)) (EdenMoment.merge (EdenMoment.single ok3058) (EdenMoment.single ok3059)))
end TiltSeg0764
#print axioms TiltSeg0764.ready
