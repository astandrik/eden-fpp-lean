import TiltDB
import TiltImport
import Zone0338
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0677

private noncomputable def pk2708 : Packet EdenMoment.prices 2708 Bundle0338.v4 :=
  witness% EdenMoment.prices 2708 Zone338.valid4 Bundle0338.v4
private theorem check2708 : test 2708 Bundle0338.v4 (EdenMoment.prices 2708) pk2708.result = true := by decide +kernel
theorem ok2708 : Done EdenMoment.prices 2708 := ⟨Bundle0338.v4,pk2708,check2708⟩

private noncomputable def pk2709 : Packet EdenMoment.prices 2709 Bundle0338.v5 :=
  witness% EdenMoment.prices 2709 Zone338.valid5 Bundle0338.v5
private theorem check2709 : test 2709 Bundle0338.v5 (EdenMoment.prices 2709) pk2709.result = true := by decide +kernel
theorem ok2709 : Done EdenMoment.prices 2709 := ⟨Bundle0338.v5,pk2709,check2709⟩

private noncomputable def pk2710 : Packet EdenMoment.prices 2710 Bundle0338.v6 :=
  witness% EdenMoment.prices 2710 Zone338.valid6 Bundle0338.v6
private theorem check2710 : test 2710 Bundle0338.v6 (EdenMoment.prices 2710) pk2710.result = true := by decide +kernel
theorem ok2710 : Done EdenMoment.prices 2710 := ⟨Bundle0338.v6,pk2710,check2710⟩

private noncomputable def pk2711 : Packet EdenMoment.prices 2711 Bundle0338.v7 :=
  witness% EdenMoment.prices 2711 Zone338.valid7 Bundle0338.v7
private theorem check2711 : test 2711 Bundle0338.v7 (EdenMoment.prices 2711) pk2711.result = true := by decide +kernel
theorem ok2711 : Done EdenMoment.prices 2711 := ⟨Bundle0338.v7,pk2711,check2711⟩
theorem ready : Complete prices 2708 2712 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2708) (EdenMoment.single ok2709)) (EdenMoment.merge (EdenMoment.single ok2710) (EdenMoment.single ok2711)))
end TiltSeg0677
#print axioms TiltSeg0677.ready
