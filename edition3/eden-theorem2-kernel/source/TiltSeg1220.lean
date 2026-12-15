import TiltDB
import TiltImport
import Zone0610
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1220

private noncomputable def pk4880 : Packet EdenMoment.prices 4880 Bundle0610.v0 :=
  witness% EdenMoment.prices 4880 Zone610.valid0 Bundle0610.v0
private theorem check4880 : test 4880 Bundle0610.v0 (EdenMoment.prices 4880) pk4880.result = true := by decide +kernel
theorem ok4880 : Done EdenMoment.prices 4880 := ⟨Bundle0610.v0,pk4880,check4880⟩

private noncomputable def pk4881 : Packet EdenMoment.prices 4881 Bundle0610.v1 :=
  witness% EdenMoment.prices 4881 Zone610.valid1 Bundle0610.v1
private theorem check4881 : test 4881 Bundle0610.v1 (EdenMoment.prices 4881) pk4881.result = true := by decide +kernel
theorem ok4881 : Done EdenMoment.prices 4881 := ⟨Bundle0610.v1,pk4881,check4881⟩

private noncomputable def pk4882 : Packet EdenMoment.prices 4882 Bundle0610.v2 :=
  witness% EdenMoment.prices 4882 Zone610.valid2 Bundle0610.v2
private theorem check4882 : test 4882 Bundle0610.v2 (EdenMoment.prices 4882) pk4882.result = true := by decide +kernel
theorem ok4882 : Done EdenMoment.prices 4882 := ⟨Bundle0610.v2,pk4882,check4882⟩

private noncomputable def pk4883 : Packet EdenMoment.prices 4883 Bundle0610.v3 :=
  witness% EdenMoment.prices 4883 Zone610.valid3 Bundle0610.v3
private theorem check4883 : test 4883 Bundle0610.v3 (EdenMoment.prices 4883) pk4883.result = true := by decide +kernel
theorem ok4883 : Done EdenMoment.prices 4883 := ⟨Bundle0610.v3,pk4883,check4883⟩
theorem ready : Complete prices 4880 4884 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4880) (EdenMoment.single ok4881)) (EdenMoment.merge (EdenMoment.single ok4882) (EdenMoment.single ok4883)))
end TiltSeg1220
#print axioms TiltSeg1220.ready
