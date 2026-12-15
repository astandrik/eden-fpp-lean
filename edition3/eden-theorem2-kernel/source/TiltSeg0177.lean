import TiltDB
import TiltImport
import Zone0088
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0177

private noncomputable def pk708 : Packet EdenMoment.prices 708 Bundle0088.v4 :=
  witness% EdenMoment.prices 708 Zone88.valid4 Bundle0088.v4
private theorem check708 : test 708 Bundle0088.v4 (EdenMoment.prices 708) pk708.result = true := by decide +kernel
theorem ok708 : Done EdenMoment.prices 708 := ⟨Bundle0088.v4,pk708,check708⟩

private noncomputable def pk709 : Packet EdenMoment.prices 709 Bundle0088.v5 :=
  witness% EdenMoment.prices 709 Zone88.valid5 Bundle0088.v5
private theorem check709 : test 709 Bundle0088.v5 (EdenMoment.prices 709) pk709.result = true := by decide +kernel
theorem ok709 : Done EdenMoment.prices 709 := ⟨Bundle0088.v5,pk709,check709⟩

private noncomputable def pk710 : Packet EdenMoment.prices 710 Bundle0088.v6 :=
  witness% EdenMoment.prices 710 Zone88.valid6 Bundle0088.v6
private theorem check710 : test 710 Bundle0088.v6 (EdenMoment.prices 710) pk710.result = true := by decide +kernel
theorem ok710 : Done EdenMoment.prices 710 := ⟨Bundle0088.v6,pk710,check710⟩

private noncomputable def pk711 : Packet EdenMoment.prices 711 Bundle0088.v7 :=
  witness% EdenMoment.prices 711 Zone88.valid7 Bundle0088.v7
private theorem check711 : test 711 Bundle0088.v7 (EdenMoment.prices 711) pk711.result = true := by decide +kernel
theorem ok711 : Done EdenMoment.prices 711 := ⟨Bundle0088.v7,pk711,check711⟩
theorem ready : Complete prices 708 712 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok708) (EdenMoment.single ok709)) (EdenMoment.merge (EdenMoment.single ok710) (EdenMoment.single ok711)))
end TiltSeg0177
#print axioms TiltSeg0177.ready
