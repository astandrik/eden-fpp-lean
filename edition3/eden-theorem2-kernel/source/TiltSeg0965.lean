import TiltDB
import TiltImport
import Zone0482
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0965

private noncomputable def pk3860 : Packet EdenMoment.prices 3860 Bundle0482.v4 :=
  witness% EdenMoment.prices 3860 Zone482.valid4 Bundle0482.v4
private theorem check3860 : test 3860 Bundle0482.v4 (EdenMoment.prices 3860) pk3860.result = true := by decide +kernel
theorem ok3860 : Done EdenMoment.prices 3860 := ⟨Bundle0482.v4,pk3860,check3860⟩

private noncomputable def pk3861 : Packet EdenMoment.prices 3861 Bundle0482.v5 :=
  witness% EdenMoment.prices 3861 Zone482.valid5 Bundle0482.v5
private theorem check3861 : test 3861 Bundle0482.v5 (EdenMoment.prices 3861) pk3861.result = true := by decide +kernel
theorem ok3861 : Done EdenMoment.prices 3861 := ⟨Bundle0482.v5,pk3861,check3861⟩

private noncomputable def pk3862 : Packet EdenMoment.prices 3862 Bundle0482.v6 :=
  witness% EdenMoment.prices 3862 Zone482.valid6 Bundle0482.v6
private theorem check3862 : test 3862 Bundle0482.v6 (EdenMoment.prices 3862) pk3862.result = true := by decide +kernel
theorem ok3862 : Done EdenMoment.prices 3862 := ⟨Bundle0482.v6,pk3862,check3862⟩

private noncomputable def pk3863 : Packet EdenMoment.prices 3863 Bundle0482.v7 :=
  witness% EdenMoment.prices 3863 Zone482.valid7 Bundle0482.v7
private theorem check3863 : test 3863 Bundle0482.v7 (EdenMoment.prices 3863) pk3863.result = true := by decide +kernel
theorem ok3863 : Done EdenMoment.prices 3863 := ⟨Bundle0482.v7,pk3863,check3863⟩
theorem ready : Complete prices 3860 3864 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3860) (EdenMoment.single ok3861)) (EdenMoment.merge (EdenMoment.single ok3862) (EdenMoment.single ok3863)))
end TiltSeg0965
#print axioms TiltSeg0965.ready
