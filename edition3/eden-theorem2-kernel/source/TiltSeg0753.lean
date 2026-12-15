import TiltDB
import TiltImport
import Zone0376
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0753

private noncomputable def pk3012 : Packet EdenMoment.prices 3012 Bundle0376.v4 :=
  witness% EdenMoment.prices 3012 Zone376.valid4 Bundle0376.v4
private theorem check3012 : test 3012 Bundle0376.v4 (EdenMoment.prices 3012) pk3012.result = true := by decide +kernel
theorem ok3012 : Done EdenMoment.prices 3012 := ⟨Bundle0376.v4,pk3012,check3012⟩

private noncomputable def pk3013 : Packet EdenMoment.prices 3013 Bundle0376.v5 :=
  witness% EdenMoment.prices 3013 Zone376.valid5 Bundle0376.v5
private theorem check3013 : test 3013 Bundle0376.v5 (EdenMoment.prices 3013) pk3013.result = true := by decide +kernel
theorem ok3013 : Done EdenMoment.prices 3013 := ⟨Bundle0376.v5,pk3013,check3013⟩

private noncomputable def pk3014 : Packet EdenMoment.prices 3014 Bundle0376.v6 :=
  witness% EdenMoment.prices 3014 Zone376.valid6 Bundle0376.v6
private theorem check3014 : test 3014 Bundle0376.v6 (EdenMoment.prices 3014) pk3014.result = true := by decide +kernel
theorem ok3014 : Done EdenMoment.prices 3014 := ⟨Bundle0376.v6,pk3014,check3014⟩

private noncomputable def pk3015 : Packet EdenMoment.prices 3015 Bundle0376.v7 :=
  witness% EdenMoment.prices 3015 Zone376.valid7 Bundle0376.v7
private theorem check3015 : test 3015 Bundle0376.v7 (EdenMoment.prices 3015) pk3015.result = true := by decide +kernel
theorem ok3015 : Done EdenMoment.prices 3015 := ⟨Bundle0376.v7,pk3015,check3015⟩
theorem ready : Complete prices 3012 3016 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3012) (EdenMoment.single ok3013)) (EdenMoment.merge (EdenMoment.single ok3014) (EdenMoment.single ok3015)))
end TiltSeg0753
#print axioms TiltSeg0753.ready
