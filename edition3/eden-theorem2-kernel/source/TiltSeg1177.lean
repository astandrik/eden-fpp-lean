import TiltDB
import TiltImport
import Zone0588
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1177

private noncomputable def pk4708 : Packet EdenMoment.prices 4708 Bundle0588.v4 :=
  witness% EdenMoment.prices 4708 Zone588.valid4 Bundle0588.v4
private theorem check4708 : test 4708 Bundle0588.v4 (EdenMoment.prices 4708) pk4708.result = true := by decide +kernel
theorem ok4708 : Done EdenMoment.prices 4708 := ⟨Bundle0588.v4,pk4708,check4708⟩

private noncomputable def pk4709 : Packet EdenMoment.prices 4709 Bundle0588.v5 :=
  witness% EdenMoment.prices 4709 Zone588.valid5 Bundle0588.v5
private theorem check4709 : test 4709 Bundle0588.v5 (EdenMoment.prices 4709) pk4709.result = true := by decide +kernel
theorem ok4709 : Done EdenMoment.prices 4709 := ⟨Bundle0588.v5,pk4709,check4709⟩

private noncomputable def pk4710 : Packet EdenMoment.prices 4710 Bundle0588.v6 :=
  witness% EdenMoment.prices 4710 Zone588.valid6 Bundle0588.v6
private theorem check4710 : test 4710 Bundle0588.v6 (EdenMoment.prices 4710) pk4710.result = true := by decide +kernel
theorem ok4710 : Done EdenMoment.prices 4710 := ⟨Bundle0588.v6,pk4710,check4710⟩

private noncomputable def pk4711 : Packet EdenMoment.prices 4711 Bundle0588.v7 :=
  witness% EdenMoment.prices 4711 Zone588.valid7 Bundle0588.v7
private theorem check4711 : test 4711 Bundle0588.v7 (EdenMoment.prices 4711) pk4711.result = true := by decide +kernel
theorem ok4711 : Done EdenMoment.prices 4711 := ⟨Bundle0588.v7,pk4711,check4711⟩
theorem ready : Complete prices 4708 4712 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4708) (EdenMoment.single ok4709)) (EdenMoment.merge (EdenMoment.single ok4710) (EdenMoment.single ok4711)))
end TiltSeg1177
#print axioms TiltSeg1177.ready
