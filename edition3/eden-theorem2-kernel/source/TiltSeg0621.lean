import TiltDB
import TiltImport
import Zone0310
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0621

private noncomputable def pk2484 : Packet EdenMoment.prices 2484 Bundle0310.v4 :=
  witness% EdenMoment.prices 2484 Zone310.valid4 Bundle0310.v4
private theorem check2484 : test 2484 Bundle0310.v4 (EdenMoment.prices 2484) pk2484.result = true := by decide +kernel
theorem ok2484 : Done EdenMoment.prices 2484 := ⟨Bundle0310.v4,pk2484,check2484⟩

private noncomputable def pk2485 : Packet EdenMoment.prices 2485 Bundle0310.v5 :=
  witness% EdenMoment.prices 2485 Zone310.valid5 Bundle0310.v5
private theorem check2485 : test 2485 Bundle0310.v5 (EdenMoment.prices 2485) pk2485.result = true := by decide +kernel
theorem ok2485 : Done EdenMoment.prices 2485 := ⟨Bundle0310.v5,pk2485,check2485⟩

private noncomputable def pk2486 : Packet EdenMoment.prices 2486 Bundle0310.v6 :=
  witness% EdenMoment.prices 2486 Zone310.valid6 Bundle0310.v6
private theorem check2486 : test 2486 Bundle0310.v6 (EdenMoment.prices 2486) pk2486.result = true := by decide +kernel
theorem ok2486 : Done EdenMoment.prices 2486 := ⟨Bundle0310.v6,pk2486,check2486⟩

private noncomputable def pk2487 : Packet EdenMoment.prices 2487 Bundle0310.v7 :=
  witness% EdenMoment.prices 2487 Zone310.valid7 Bundle0310.v7
private theorem check2487 : test 2487 Bundle0310.v7 (EdenMoment.prices 2487) pk2487.result = true := by decide +kernel
theorem ok2487 : Done EdenMoment.prices 2487 := ⟨Bundle0310.v7,pk2487,check2487⟩
theorem ready : Complete prices 2484 2488 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2484) (EdenMoment.single ok2485)) (EdenMoment.merge (EdenMoment.single ok2486) (EdenMoment.single ok2487)))
end TiltSeg0621
#print axioms TiltSeg0621.ready
