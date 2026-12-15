import TiltDB
import TiltImport
import Zone0382
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0765

private noncomputable def pk3060 : Packet EdenMoment.prices 3060 Bundle0382.v4 :=
  witness% EdenMoment.prices 3060 Zone382.valid4 Bundle0382.v4
private theorem check3060 : test 3060 Bundle0382.v4 (EdenMoment.prices 3060) pk3060.result = true := by decide +kernel
theorem ok3060 : Done EdenMoment.prices 3060 := ⟨Bundle0382.v4,pk3060,check3060⟩

private noncomputable def pk3061 : Packet EdenMoment.prices 3061 Bundle0382.v5 :=
  witness% EdenMoment.prices 3061 Zone382.valid5 Bundle0382.v5
private theorem check3061 : test 3061 Bundle0382.v5 (EdenMoment.prices 3061) pk3061.result = true := by decide +kernel
theorem ok3061 : Done EdenMoment.prices 3061 := ⟨Bundle0382.v5,pk3061,check3061⟩

private noncomputable def pk3062 : Packet EdenMoment.prices 3062 Bundle0382.v6 :=
  witness% EdenMoment.prices 3062 Zone382.valid6 Bundle0382.v6
private theorem check3062 : test 3062 Bundle0382.v6 (EdenMoment.prices 3062) pk3062.result = true := by decide +kernel
theorem ok3062 : Done EdenMoment.prices 3062 := ⟨Bundle0382.v6,pk3062,check3062⟩

private noncomputable def pk3063 : Packet EdenMoment.prices 3063 Bundle0382.v7 :=
  witness% EdenMoment.prices 3063 Zone382.valid7 Bundle0382.v7
private theorem check3063 : test 3063 Bundle0382.v7 (EdenMoment.prices 3063) pk3063.result = true := by decide +kernel
theorem ok3063 : Done EdenMoment.prices 3063 := ⟨Bundle0382.v7,pk3063,check3063⟩
theorem ready : Complete prices 3060 3064 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3060) (EdenMoment.single ok3061)) (EdenMoment.merge (EdenMoment.single ok3062) (EdenMoment.single ok3063)))
end TiltSeg0765
#print axioms TiltSeg0765.ready
