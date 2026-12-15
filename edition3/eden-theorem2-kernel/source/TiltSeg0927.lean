import TiltDB
import TiltImport
import Zone0463
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0927

private noncomputable def pk3708 : Packet EdenMoment.prices 3708 Bundle0463.v4 :=
  witness% EdenMoment.prices 3708 Zone463.valid4 Bundle0463.v4
private theorem check3708 : test 3708 Bundle0463.v4 (EdenMoment.prices 3708) pk3708.result = true := by decide +kernel
theorem ok3708 : Done EdenMoment.prices 3708 := ⟨Bundle0463.v4,pk3708,check3708⟩

private noncomputable def pk3709 : Packet EdenMoment.prices 3709 Bundle0463.v5 :=
  witness% EdenMoment.prices 3709 Zone463.valid5 Bundle0463.v5
private theorem check3709 : test 3709 Bundle0463.v5 (EdenMoment.prices 3709) pk3709.result = true := by decide +kernel
theorem ok3709 : Done EdenMoment.prices 3709 := ⟨Bundle0463.v5,pk3709,check3709⟩

private noncomputable def pk3710 : Packet EdenMoment.prices 3710 Bundle0463.v6 :=
  witness% EdenMoment.prices 3710 Zone463.valid6 Bundle0463.v6
private theorem check3710 : test 3710 Bundle0463.v6 (EdenMoment.prices 3710) pk3710.result = true := by decide +kernel
theorem ok3710 : Done EdenMoment.prices 3710 := ⟨Bundle0463.v6,pk3710,check3710⟩

private noncomputable def pk3711 : Packet EdenMoment.prices 3711 Bundle0463.v7 :=
  witness% EdenMoment.prices 3711 Zone463.valid7 Bundle0463.v7
private theorem check3711 : test 3711 Bundle0463.v7 (EdenMoment.prices 3711) pk3711.result = true := by decide +kernel
theorem ok3711 : Done EdenMoment.prices 3711 := ⟨Bundle0463.v7,pk3711,check3711⟩
theorem ready : Complete prices 3708 3712 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3708) (EdenMoment.single ok3709)) (EdenMoment.merge (EdenMoment.single ok3710) (EdenMoment.single ok3711)))
end TiltSeg0927
#print axioms TiltSeg0927.ready
