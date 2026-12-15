import TiltDB
import TiltImport
import Zone0378
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0757

private noncomputable def pk3028 : Packet EdenMoment.prices 3028 Bundle0378.v4 :=
  witness% EdenMoment.prices 3028 Zone378.valid4 Bundle0378.v4
private theorem check3028 : test 3028 Bundle0378.v4 (EdenMoment.prices 3028) pk3028.result = true := by decide +kernel
theorem ok3028 : Done EdenMoment.prices 3028 := ⟨Bundle0378.v4,pk3028,check3028⟩

private noncomputable def pk3029 : Packet EdenMoment.prices 3029 Bundle0378.v5 :=
  witness% EdenMoment.prices 3029 Zone378.valid5 Bundle0378.v5
private theorem check3029 : test 3029 Bundle0378.v5 (EdenMoment.prices 3029) pk3029.result = true := by decide +kernel
theorem ok3029 : Done EdenMoment.prices 3029 := ⟨Bundle0378.v5,pk3029,check3029⟩

private noncomputable def pk3030 : Packet EdenMoment.prices 3030 Bundle0378.v6 :=
  witness% EdenMoment.prices 3030 Zone378.valid6 Bundle0378.v6
private theorem check3030 : test 3030 Bundle0378.v6 (EdenMoment.prices 3030) pk3030.result = true := by decide +kernel
theorem ok3030 : Done EdenMoment.prices 3030 := ⟨Bundle0378.v6,pk3030,check3030⟩

private noncomputable def pk3031 : Packet EdenMoment.prices 3031 Bundle0378.v7 :=
  witness% EdenMoment.prices 3031 Zone378.valid7 Bundle0378.v7
private theorem check3031 : test 3031 Bundle0378.v7 (EdenMoment.prices 3031) pk3031.result = true := by decide +kernel
theorem ok3031 : Done EdenMoment.prices 3031 := ⟨Bundle0378.v7,pk3031,check3031⟩
theorem ready : Complete prices 3028 3032 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3028) (EdenMoment.single ok3029)) (EdenMoment.merge (EdenMoment.single ok3030) (EdenMoment.single ok3031)))
end TiltSeg0757
#print axioms TiltSeg0757.ready
